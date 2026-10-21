/**
 * Created on 2025/10/10
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import ohos.webview.WebviewController
import ohos.resource_manager.*
import stdx.encoding.json.JsonValue
import appauth.AuthorizationRequest
import appauth.AuthUri
import appauth.AuthorizationServiceConfiguration
import appauth.AuthorizationRequest_Builder
import appauth.AuthState
import std.sync.ReentrantMutex
import stdx.encoding.json.JsonException
import ohos.preferences.Preferences
import ohos.preferences.ValueType
import appauth.AuthorizationService
import appauth.RegistrationRequest_Builder
import appauth.ClientSecretBasic
import std.collection.ArrayList
import appauth.AuthorizationException
import appauth.AuthorizationResponse_Builder
import appauth.TokenResponse
import appauth.TokenRequest
import appauth.ClientSecretPost
import appauth.RegistrationResponse

@Entry
@Component
public class MainRegistration {
    // -------- 授权平台的相关信息
    // 在授权平台上注册的应用的id
    var cliendId: String = ""
    // 授权平台生成的应用的密钥
    var clientSecret = ""
    // 授权信息回调地址（一般在授权平台上自定义填写）
    var redirectUri: String = ""
    // 授权范围（不同授权平台的范围可能有不同，参考授权平台的相关文档）
    var authorizationScope: String = "openid email"
    // 授权请求地址
    var authorizationEndpointUri: String = ""
    // 令牌请求地址
    var tokenEndpointUri: String = ""
    // discovery文档地址（discovery文档一般会保存所有的授权相关的信息）
    var discoveryUri: String = ""
    // 授权模式，code表示授权码模式
    var responseType: String = "code"
    // 用户信息请求地址---非必须，有的平台可能不提供
    var userInfoEndpointUri: String = ""
    // 动态注册请求地址---非必须，有的平台可能不提供
    var registrationEndpointUri: String = ""
    // 令牌注销请求地址---非必须，有的平台可能不提供
    var endSessionEndpoint: String = ""

    public let TAG: String = "MainRegistration"
    let KEY_STATE: String = "state"
    let stageContext = Global.getCurrentStageContext()
    let preferences = Preferences.getPreferences(stageContext, "myPreferences")

    var webController: WebviewController = WebviewController()

    @State
    var currentUrl: String = "https://www.baidu.com"

    var configIsReady: Bool = true

    var service: AuthorizationService = AuthorizationService()
    var authState: ?AuthState = Option<AuthState>.None
    var authorizationRequestString: String = ""

    let mPrefsLock: ReentrantMutex = ReentrantMutex()

    func build() {
        Column {
            Button("webView触发动态注册")
                .fontSize(14).width(100.percent).margin(5)
                .onClick {
                    =>
                        Hilog.error(666, TAG, "------------> webView触发动态注册")
                        registrationInit()
                }

            Button("webView加载授权请求界面")
                .fontSize(14).width(100.percent).margin(5)
                .onClick {
                    =>
                        Hilog.error(666, TAG, "------------> webView加载授权请求界面")
                        if (authorizationEndpointUri == "" || tokenEndpointUri == "" || redirectUri == "") {
                            Hilog.error(666, TAG, "------------> 请确认授权平台的相关信息存在")
                        } else {
                            var request = createAuthRequest()
                            authorizationRequestString = request.jsonSerializeString()
                            webController.loadUrl(request.toUri().toString())
                        }
                }

            Button("令牌刷新")
                .fontSize(14).width(100.percent).margin(5)
                .onClick {
                    =>
                        Hilog.error(666, TAG, "------------> 令牌刷新")
                        refreshToken()
                }

            Web(src: currentUrl, controller: webController)
                .width(100.percent)
                .onPageBegin({event: OnPageEvent =>
                    Hilog.error(666, TAG, "------------> onPageBegin")
                })
                .onPageEnd({event: OnPageEvent =>
                    Hilog.error(666, TAG, "------------> onPageEnd: ${event.url}")
                    // webView上登录/授权后，接收到的返回信息，是授权平台填写的回调地址和code授权码、state状态标记
                    getToken(event.url)
                })
                .onLoadIntercept({event: WebResourceRequest =>
                    Hilog.error(666, TAG, "------------> onLoadIntercept")
                    return false
                })
        }
    }
    
    public func registrationInit(): Unit {
        var configurationOption = getCurrentState().getAuthorizationServiceConfiguration()
        if (cliendId.isEmpty()) {
            discoveryInit()
        } else {
            if (registrationEndpointUri.isEmpty()) {
            	discoveryInit()
            } else {
            	setRegistrationRequest(configurationOption.getOrThrow())
            }
        }
    }

    private func discoveryInit() {
        // discovery文档路径为空时，用其他路径组合构建AuthorizationServiceConfiguration
    	if (discoveryUri.isEmpty()) {
            var authEndpointUriTmp = AuthUri.parse(authorizationEndpointUri)
            var tokenEndpointUriTmp = AuthUri.parse(tokenEndpointUri)
            var registrationEndpointUriTmp = AuthUri.parse(discoveryUri)
            var endSessionEndpointTmp = AuthUri.parse(discoveryUri)
            var configuration = AuthorizationServiceConfiguration(authEndpointUriTmp, tokenEndpointUriTmp, registrationEndpointUriTmp, endSessionEndpointTmp)
            var currentState = AuthState(configuration)
            replace(currentState)
            setRegistrationRequest(configuration)
        } else {
            // discovery文档路径不为空，下载discovery文档，构建AuthorizationServiceConfiguration
            var discoveryUriTmp = AuthUri.parse(discoveryUri) // 从网络上下载信息
            var callBack = { config: ?AuthorizationServiceConfiguration, ex: ?AuthorizationException =>
                if (ex.isNone() && config.isSome()) {
                    var currentState = AuthState(config.getOrThrow())
                    replace(currentState)
                    setRegistrationRequest(config.getOrThrow())
                    Hilog.error(666, TAG, "------------> 检索discovery文档成功")
                } else {
                    Hilog.error(666, TAG, "------------> 检索discovery文档失败：${ex.getOrThrow().message}")
                }
            }
            AuthorizationServiceConfiguration.fetchFromUrl(discoveryUriTmp, callBack)
        }
    }
    // 发起注册请求
    public func setRegistrationRequest(configuration: AuthorizationServiceConfiguration): Unit {
        Hilog.error(666, TAG, "------------> 发起注册请求")
        var redirectUriTmp = AuthUri.parse(redirectUri)
        var uriList = ArrayList<AuthUri>()
        uriList.add(redirectUriTmp)
        var builder = RegistrationRequest_Builder(configuration, uriList)
            .setTokenEndpointAuthenticationMethod(ClientSecretBasic.NAME)
        var request = builder.build()
        var callBack = { response: ?RegistrationResponse, ex: ?AuthorizationException =>
            if (ex.isNone() && response.isSome()) {
            	cliendId = response.getOrThrow().clientId
                Hilog.error(666, TAG, "------------> 注册成功cliendId: ${cliendId}")
                clientSecret = response.getOrThrow().clientSecret
                Hilog.error(666, TAG, "------------> 注册成功clientSecret: ${clientSecret}")
                Hilog.error(666, TAG, "------------> 注册成功")
            } else {
                Hilog.error(666, TAG, "------------> 注册失败：${ex.getOrThrow().message}")
            }
        }
        service.performRegistrationRequest(request, "ARTest", callBack)
    }

    // 构建授权请求对象
    public func createAuthRequest(): AuthorizationRequest {
    	var builderAuthorization = AuthUri.parse(authorizationEndpointUri).buildUpon()
        var builderToken = AuthUri.parse(tokenEndpointUri).buildUpon()

        var configuration = AuthorizationServiceConfiguration(builderAuthorization.build(), builderToken.build())
        var redirectUriTmp = AuthUri.parse(redirectUri)
        var builder = AuthorizationRequest_Builder(configuration, cliendId, responseType, redirectUriTmp).setScope(authorizationScope)
        return builder.build()
    }

    // 处理授权请求返回，发起token请求
    public func getToken(response: String) {
        // 判断返回值是不是以回调地址开头
        // 是，表示是需要处理的返回值
        // 不是，表示可能是后续重定向之类的，不做处理
        if (!response.startsWith(redirectUri) || response.contains(currentUrl)) {
            Hilog.error(666, TAG, "------------> 拦截非token请求")
        	return
        }
        var responseUri = AuthUri.parse(response).buildUpon().build()
        var errorMsg = responseUri.getQueryParameter("error")
        if (!errorMsg.isEmpty()) {
        	Hilog.error(666, TAG, "------------> 返回值报错：${errorMsg}")
            return
        }

        var authorizationRequest = AuthorizationRequest.jsonDeserialize(authorizationRequestString)
        var authorizationResponse = AuthorizationResponse_Builder(authorizationRequest)
            .setState(responseUri.getQueryParameter("state"))
            .setAuthorizationCode(responseUri.getQueryParameter("code"))
            .build()
        var callBack = { response: ?TokenResponse, ex: ?AuthorizationException =>
            if (ex.isNone() && response.isSome()) {
            	var currentState = getCurrentState()
                currentState.update(response, ex)
                replace(currentState)
                Hilog.error(666, TAG, "------------> 请求令牌成功")
                return true
            } else {
                Hilog.error(666, TAG, "------------> 请求令牌失败：${ex.getOrThrow().message}")
                return false
            }
        }

        var request: TokenRequest = authorizationResponse.createTokenExchangeRequest()
        service.performTokenRequest(request, ClientSecretPost(clientSecret), callBack)
    }

    // token 过期刷新，有部分测试的token不随着每次请求自定刷新
    public func refreshToken() {
        var request = getCurrentState().createTokenRefreshRequest()
        var clientAuthentication = getCurrentState().getClientAuthentication()
        var callBack = { response: ?TokenResponse, ex: ?AuthorizationException =>
            if (ex.isNone() && response.isSome()) {
            	var currentState = getCurrentState()
                currentState.update(response, ex)
                replace(currentState)
                Hilog.error(666, TAG, "------------> 令牌刷新成功")
                return true
            } else {
                Hilog.error(666, TAG, "------------> 令牌刷新失败：${ex.getOrThrow().message}")
                return false
            }
        }
        service.performTokenRequest(request, clientAuthentication, callBack)
    }

    // ----------------- 本地持久化的一些方法
    private func readState(): AuthState {
        mPrefsLock.lock()
        try {
        	var currentState: String = ""
            var value = preferences.get(KEY_STATE, ValueType.string(""))
            match (value) {
            	case ValueType.string(n) => currentState = n
                case _ => Hilog.error(666, TAG, "------------> 获取到的值不是String类型")
            }
            if (currentState.isEmpty()) {
            	return AuthState()
            } else {
            	return AuthState.jsonDeserialize(currentState)
            }
        } catch (e: JsonException) {
        	return AuthState()
        } finally {
        	mPrefsLock.unlock()
        }
    }

    private func writeState(state: AuthState) {
        mPrefsLock.lock()
        try {
        	if (preferences.has(KEY_STATE)) {
        		preferences.delete(KEY_STATE)
        	}
            preferences.put(KEY_STATE, ValueType.string(state.jsonSerializeString()))
            preferences.flush()
        } finally {
        	mPrefsLock.unlock()
        }
    }

    private func replace(state: AuthState): AuthState {
        writeState(state)
        authState = state
        return authState.getOrThrow()
    }

    private func getCurrentState(): AuthState {
        if (authState.isSome()) {
            return authState.getOrThrow()
        }
        authState = readState()
        return authState.getOrThrow()
    }
}