package appauth

import std.collection.HashMap
import std.collection.HashSet
import std.collection.Set
import std.collection.Map
import std.collection.TreeMap
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

public class TokenRequest {
    static let KEY_CONFIGURATION: String = "configuration"
    static let KEY_CLIENT_ID: String = "clientId"
    static let KEY_NONCE: String = "nonce"
    static let KEY_GRANT_TYPE: String = "grantType"
    static let KEY_REDIRECT_URI: String = "redirectUri"
    static let KEY_SCOPE: String = "scope"
    static let KEY_AUTHORIZATION_CODE: String = "authorizationCode"
    static let KEY_REFRESH_TOKEN: String = "refreshToken"
    static let KEY_CODE_VERIFIER: String = "codeVerifier"
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"

    public static let PARAM_CLIENT_ID: String = "client_id"
    static let PARAM_CODE: String = "code"
    static let PARAM_CODE_VERIFIER: String = "code_verifier"
    static let PARAM_GRANT_TYPE: String = "grant_type"
    static let PARAM_REDIRECT_URI: String = "redirect_uri"
    static let PARAM_REFRESH_TOKEN: String = "refresh_token"
    static let PARAM_SCOPE: String = "scope"
    private static let PARAMS_ARRAY: Array<String> = [
            PARAM_CLIENT_ID,
            PARAM_CODE,
            PARAM_CODE_VERIFIER,
            PARAM_GRANT_TYPE,
            PARAM_REDIRECT_URI,
            PARAM_REFRESH_TOKEN,
            PARAM_SCOPE
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)

    public static let GRANT_TYPE_CLIENT_CREDENTIALS: String = "client_credentials"

    public let configuration: AuthorizationServiceConfiguration
    public let nonce: String
    public let clientId: String
    public let grantType: String
    public let redirectUri: Option<AuthUri>
    public let authorizationCode: String
    public let scope: String
    public let refreshToken: String
    public let codeVerifier: String
    public let additionalParameters: Map<String, String>
    
    init(
        configuration: AuthorizationServiceConfiguration,
        nonce: String,
        clientId: String,
        grantType: String,
        redirectUri: Option<AuthUri>,
        authorizationCode: String,
        scope: String,
        refreshToken: String,
        codeVerifier: String,
        additionalParameters: Map<String, String>
    ) {
    	this.configuration = configuration
        this.clientId = clientId
        this.nonce = nonce
        this.grantType = grantType
        this.redirectUri = redirectUri
        this.scope = scope
        this.authorizationCode = authorizationCode
        this.refreshToken = refreshToken
        this.codeVerifier = codeVerifier
        this.additionalParameters = additionalParameters
    }

    /**
     * 获取scope集合
     * @return scope集合
     */
    public func getScopeSet(): Set<String> {
    	return AsciiStringListUtil.stringToSet(scope)
    }

    /**
     * 获取请求参数
     * @return 请求参数映射
     */
    public func getRequestParameters(): Map<String, String> {
        var params = HashMap<String, String>()
        params.add(PARAM_GRANT_TYPE, grantType)

        if (let Some(value) <- redirectUri) {
        	params.add(PARAM_REDIRECT_URI, value.toString())
        }
        params.add(PARAM_CODE, authorizationCode)
        params.add(PARAM_REFRESH_TOKEN, refreshToken)
        params.add(PARAM_CODE_VERIFIER, codeVerifier)
        params.add(PARAM_SCOPE, scope)

        var keys = additionalParameters.keys()
        for (key in keys) {
            var value = additionalParameters.get(key).getOrThrow()
        	params.add(key, value)
        }
        return params
    }

    /**
     * 将对象序列化为JSON对象
     * @return JSON对象
     */
    public func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, KEY_CONFIGURATION, configuration.toJson())
        JsonUtil.put(json, KEY_CLIENT_ID, clientId)
        JsonUtil.putIfNotNull(json, KEY_NONCE, nonce)
        JsonUtil.put(json, KEY_GRANT_TYPE, grantType)
        JsonUtil.putIfNotNull(json, KEY_REDIRECT_URI, redirectUri)
        JsonUtil.putIfNotNull(json, KEY_SCOPE, scope)
        JsonUtil.putIfNotNull(json, KEY_AUTHORIZATION_CODE, authorizationCode)
        JsonUtil.putIfNotNull(json, KEY_REFRESH_TOKEN, refreshToken)
        JsonUtil.putIfNotNull(json, KEY_CODE_VERIFIER, codeVerifier)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS, JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    /**
     * 将对象序列化为JSON字符串
     * @return JSON字符串
     */
    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    /**
     * 从JSON对象反序列化为TokenRequest对象
     * @param json JSON对象
     * @return TokenRequest对象
     */
    public static func jsonDeserialize(json: JsonObject): TokenRequest {
        return TokenRequest(
                AuthorizationServiceConfiguration.fromJson(json.get(KEY_CONFIGURATION).getOrThrow().toString()),
                JsonUtil.getStringIfDefined(json, KEY_NONCE),
                JsonUtil.getString(json, KEY_CLIENT_ID),
                JsonUtil.getString(json, KEY_GRANT_TYPE),
                JsonUtil.getUriIfDefined(json, KEY_REDIRECT_URI),
                JsonUtil.getStringIfDefined(json, KEY_AUTHORIZATION_CODE),
                JsonUtil.getStringIfDefined(json, KEY_SCOPE),
                JsonUtil.getStringIfDefined(json, KEY_REFRESH_TOKEN),
                JsonUtil.getStringIfDefined(json, KEY_CODE_VERIFIER),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    /**
     * 从JSON字符串反序列化为TokenRequest对象
     * @param json JSON字符串
     * @return TokenRequest对象
     */
    public static func jsonDeserialize(json: String): TokenRequest {
        return jsonDeserialize(JsonValue.fromStr(json).asObject())
    }
}

public class TokenRequest_Builder {
    private var mConfiguration: AuthorizationServiceConfiguration
    private var mClientId: String = ""
    private var mNonce: String = ""
    private var mGrantType: String = ""
    private var mRedirectUri: Option<AuthUri>
    private var mScope: String = ""
    private var mAuthorizationCode: String = ""
    private var mRefreshToken: String = ""
    private var mCodeVerifier: String = ""
    private var mAdditionalParameters: Map<String, String>

    public init(configuration: AuthorizationServiceConfiguration, clientId: String) {
        mConfiguration = configuration
        if (clientId.isEmpty()) {
        	throw NoneValueException("clientId cannot be empty")
        } else {
        	mClientId = clientId
        }
        mRedirectUri = Option<AuthUri>.None
    	mAdditionalParameters = TreeMap<String, String>()
    }

    /**
     * 设置配置信息
     * @param configuration 授权服务配置
     * @return TokenRequest_Builder对象
     */
    public func setConfiguration(configuration: AuthorizationServiceConfiguration): TokenRequest_Builder {
        mConfiguration = configuration
    	return this
    }
    
    /**
     * 设置客户端ID
     * @param clientId 客户端ID
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当客户端ID为空时抛出异常
     */
    public func setClientId(clientId: String): TokenRequest_Builder {
        if (clientId.isEmpty()) {
        	throw NoneValueException("clientId cannot be empty")
        } else {
        	mClientId = clientId
        }
    	return this
    }

    /**
     * 设置nonce值
     * @param nonce nonce值
     * @return TokenRequest_Builder对象
     */
    public func setNonce(nonce: String): TokenRequest_Builder {
        mNonce = nonce
    	return this
    }

    /**
     * 设置授权类型
     * @param grantType 授权类型
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当授权类型为空时抛出异常
     */
    public func setGrantType(grantType: String): TokenRequest_Builder {
        if (grantType.isEmpty()) {
        	throw NoneValueException("grantType cannot be empty")
        } else {
        	mGrantType = grantType
        }
    	return this
    }

    /**
     * 设置重定向URI
     * @param redirectUri 重定向URI
     * @return TokenRequest_Builder对象
     */
    public func setRedirectUri(redirectUri: AuthUri): TokenRequest_Builder {
        if (redirectUri.getScheme().isEmpty()) {
        	throw NoneValueException("redirectUri must have a scheme")
        }
        mRedirectUri = redirectUri
    	return this
    }

    /**
     * 设置作用域
     * @param scope 作用域
     * @return TokenRequest_Builder对象
     */
    public func setScope(scope: String): TokenRequest_Builder {
        setScopes(scope.split(" +"))
    	return this
    }

    /**
     * 设置作用域数组
     * @param scopes 作用域数组
     * @return TokenRequest_Builder对象
     */
    public func setScopes(scopes: Array<String>): TokenRequest_Builder {
        mScope = AsciiStringListUtil.iterableToString(scopes)
    	return this
    }

    /**
     * 设置授权码
     * @param authorizationCode 授权码
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当授权码为空时抛出异常
     */
    public func setAuthorizationCode(authorizationCode: String): TokenRequest_Builder {
        if (authorizationCode.isEmpty()) {
        	throw NoneValueException("authorizationCode cannot be empty")
        } else {
        	mAuthorizationCode = authorizationCode
        }
    	return this
    }

    /**
     * 设置刷新令牌
     * @param refreshToken 刷新令牌
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当刷新令牌为空时抛出异常
     */
    public func setRefreshToken(refreshToken: String): TokenRequest_Builder {
        if (refreshToken.isEmpty()) {
        	throw NoneValueException("refreshToken cannot be empty")
        } else {
        	mRefreshToken = refreshToken
        }
    	return this
    }

    /**
     * 设置代码验证器
     * @param codeVerifier 代码验证器
     * @return TokenRequest_Builder对象
     */
    public func setCodeVerifier(codeVerifier: String): TokenRequest_Builder {
        CodeVerifierUtil.checkCodeVerifier(codeVerifier)
        mCodeVerifier = codeVerifier
    	return this
    }

    /**
     * 设置附加参数
     * @param additionalParameters 附加参数
     * @return TokenRequest_Builder对象
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): TokenRequest_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, TokenRequest.BUILT_IN_PARAMS)
    	return this
    }

    /**
     * 构建TokenRequest对象
     * @return TokenRequest对象
     * @throws NoneValueException 当必要参数缺失时抛出异常
     * @throws IllegalStateException 当授权类型无法推断时抛出异常
     */
    public func build(): TokenRequest {
        var grantType = inferGrantType()
        if (GrantTypeValues.AUTHORIZATION_CODE == grantType && mAuthorizationCode.isEmpty()) {
            throw NoneValueException("authorization code must be specified for grant_type = ${GrantTypeValues.AUTHORIZATION_CODE}")
        }

        if (GrantTypeValues.REFRESH_TOKEN == grantType && mRefreshToken.isEmpty()) {
            throw NoneValueException("refresh token must be specified for grant_type = ${GrantTypeValues.REFRESH_TOKEN}")
        }

        if (GrantTypeValues.AUTHORIZATION_CODE == grantType && mRedirectUri.isNone()) {
            throw NoneValueException("no redirect URI specified on token request for code exchange")
        }
    	return TokenRequest(
                    mConfiguration,
                    mNonce,
                    mClientId,
                    grantType,
                    mRedirectUri,
                    mAuthorizationCode,
                    mScope,
                    mRefreshToken,
                    mCodeVerifier,
                    mAdditionalParameters)
    }

    private func inferGrantType(): String {
        if (!mGrantType.isEmpty()) {
        	return mGrantType
        } else if (!mAuthorizationCode.isEmpty()) {
        	return GrantTypeValues.AUTHORIZATION_CODE
        } else if (!mRefreshToken.isEmpty()) {
        	return GrantTypeValues.REFRESH_TOKEN
        } else {
            throw IllegalStateException("grant type not specified and cannot be inferred")
        }
    }
}