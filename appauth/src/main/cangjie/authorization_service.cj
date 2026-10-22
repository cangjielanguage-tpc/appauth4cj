package appauth

import ohos.ability.UIAbilityContext
import ohos.net.http.createHttp
import ohos.hilog.Hilog
import std.collection.*
import ohos.net.http.*

public class AuthorizationService {

    public AuthorizationService() {}

    public func performTokenRequest(request: TokenRequest, callback: (?TokenResponse, ?AuthorizationException) -> Bool): Unit {
        performTokenRequest(request, NoClientAuthentication.INSTANCE, callback)
    }

    public func performTokenRequest(request: TokenRequest, clientAuthentication: ClientAuthentication, callback: (?TokenResponse, ?AuthorizationException) -> Bool): Unit  {
        TokenRequestTask(request, clientAuthentication, callback, true).executeAsync()
    }

    public func performRegistrationRequest(request: RegistrationRequest, clientName: String, callback: (?RegistrationResponse, ?AuthorizationException) -> Unit): Unit  {
        RegistrationRequestTask(request, clientName, callback).executeAsync()
    }
}

class TokenRequestTask {
    private var mRequest: TokenRequest
    private var mClientAuthentication: ClientAuthentication
    private var mCallback: (?TokenResponse, ?AuthorizationException) -> Bool
    private var mSkipIssuerHttpsCheck: Bool

    init(
        request: TokenRequest,
        clientAuthentication: ClientAuthentication,
        callback: (?TokenResponse, ?AuthorizationException) -> Bool,
        skipIssuerHttpsCheck: Bool
    ) {
        mRequest = request
        mClientAuthentication = clientAuthentication
        mCallback = callback
        mSkipIssuerHttpsCheck = skipIssuerHttpsCheck
    }

    // 异步请求
    func executeAsync(): Unit {
        // 组合请求参数，发起令牌请求
        // 接收到返回值，分析处理后，通过callback方法返回给主线程
        let httpRequest = createHttp()

        // 用于订阅HTTP响应头，此接口会比request请求先返回
        httpRequest.onHeadersReceive({header: HashMap<String, String> =>
            Hilog.error(0, "test", "header: ${header}")
        })

        var headerMap: HashMap<String, String> = HashMap<String, String>()
        headerMap.add("Content-Type", "application/x-www-form-urlencoded")
        headerMap.add("Accept", "application/json")
        headerMap.add(all: mClientAuthentication.getRequestHeaders(mRequest.clientId))

        var parameters = mRequest.getRequestParameters()
        var clientAuthParams = mClientAuthentication.getRequestParameters(mRequest.clientId)
        parameters.add(all: clientAuthParams)
        var queryData: String = UriUtil.formUrlEncode(parameters)

        let option = HttpRequestOptions(
            method: RequestMethod.POST, // 默认为http.RequestMethod.GET
            extraData: HttpData.STRING_DATA(queryData), // 当使用POST请求时此字段用于传递内容
            expectDataType: HttpDataType.STRING,
            usingCache: true, // 可选，默认为true
            header: headerMap, // 添加header字段
            readTimeout: 60000, // 可选，默认为60000ms
            connectTimeout: 60000 // 可选，默认为60000ms
        )

        // 填写HTTP请求的URL地址，可以带参数也可以不带参数。URL地址需要自定义。请求的参数可以在extraData中指定
        var requestString = mRequest.configuration.tokenEndpoint.getOrThrow().toString()
        httpRequest.request(requestString, { err, resp =>
            if (let Some(e) <- err) {
                Hilog.error(0, "test","exception: ${e.message}")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR,
                    "Failed to complete exchange request")
                mCallback(Option<TokenResponse>.None, ex)
                return
            }
            if (let Some(r) <- resp) {
                var responseCode = r.responseCode.getValue()
                var responseString = r.result.toString()
                if (responseCode == 200) {
                    var responseJson = JsonValue.fromStr(responseString).asObject()
                    var response: TokenResponse = TokenResponse_Builder(mRequest).fromResponseJson(responseJson).build()
                    if (response.idToken.isEmpty()) {
                        mCallback(response, Option<AuthorizationException>.None)
                        return
                    } else {
                        try {
                            var idToken: IdToken = IdToken.from(response.idToken)
                            try {
                                idToken.validate(mRequest)
                                mCallback(response, Option<AuthorizationException>.None)
                                return
                            } catch (ex: AuthorizationException) {
                                mCallback(Option<TokenResponse>.None, ex)
                                return
                            }
                        } catch (e: IllegalArgumentException) {
                            var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_PARSING_ERROR,
                                e.message)
                            mCallback(Option<TokenResponse>.None, ex)
                            return
                        }
                    }
                } else {
                	// 其他返回码，表示有异常
                    var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR,
                    "response code is not 200")
                    mCallback(Option<TokenResponse>.None, ex)
                }
            } else {
                Hilog.error(0, "test", "resp is none")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR,
                    "resp is none")
                mCallback(Option<TokenResponse>.None, ex)
                return
            }
            httpRequest.destroy()
        }, options: option)
    }
}

class RegistrationRequestTask {
    private var mRequest: RegistrationRequest
    private var clientName: String = ""
    private var mCallback: (?RegistrationResponse, ?AuthorizationException) -> Unit

    init(
        request: RegistrationRequest,
        name: String,
        callback: (?RegistrationResponse, ?AuthorizationException) -> Unit
    ) {
        mRequest = request
        clientName = name
        mCallback = callback
    }

    func executeAsync(): Unit {
        let httpRequest = createHttp()
        var headerMap: HashMap<String, String> = HashMap<String, String>()
        headerMap.add("Content-Type", "application/json")

        var parameters = HashMap<String, String>()
        var redirectUris = mRequest.redirectUris.toString()
        parameters.add("redirect_uris", redirectUris)
        parameters.add("client_name", clientName)
        var queryData: String = UriUtil.formUrlEncode(parameters)

        let option = HttpRequestOptions(
            method: RequestMethod.POST,
            extraData: HttpData.STRING_DATA(queryData),
            expectDataType: HttpDataType.STRING,
            usingCache: true,
            header: headerMap,
            readTimeout: 60000,
            connectTimeout: 60000
        )

        var requestString = mRequest.configuration.registrationEndpoint.getOrThrow().toString()
        httpRequest.request(requestString, { err, resp =>
            if (let Some(e) <- err) {
                Hilog.error(0, "RegistrationRequestTask","exception: ${e.message}")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR,
                    "Failed to complete exchange request")
                mCallback(Option<RegistrationResponse>.None, ex)
                return
            }

            if (let Some(r) <- resp) {
                var responseCode = r.responseCode.getValue()
                var responseString = r.result.toString()
                if (responseCode == 200) {
                    var responseJson = JsonValue.fromStr(responseString).asObject()
                    var response: RegistrationResponse = RegistrationResponse_Builder(mRequest).fromResponseJson(responseJson).build()
                    mCallback(response, Option<AuthorizationException>.None)
                } else {
                    var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.REGISTRATION_REQUEST_ERRORS_OTHER,
                        "response code is not 200")
                    mCallback(Option<RegistrationResponse>.None, ex)
                }
            }
            httpRequest.destroy()
        }, options: option)
    }
}
