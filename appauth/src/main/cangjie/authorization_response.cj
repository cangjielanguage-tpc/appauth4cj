package appauth

import std.collection.HashSet
import std.collection.Map
import std.collection.TreeMap
import ohos.system_date_time.SystemDateTime
import std.collection.Set
import std.collection.HashMap
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

public class AuthorizationResponse <: AuthorizationManagementResponse {
    public static let EXTRA_RESPONSE: String = "net.openid.appauth.AuthorizationResponse"
    public static let TOKEN_TYPE_BEARER: String = "bearer"

    public static let MILLIS_PER_SECOND: Int64 = 1000

    static let KEY_REQUEST: String = "request"
    static let KEY_ADDITIONAL_PARAMETERS: String = "additional_parameters"
    static let KEY_EXPIRES_AT: String = "expires_at"
    static let KEY_STATE: String = "state"
    static let KEY_TOKEN_TYPE: String = "token_type"
    static let KEY_AUTHORIZATION_CODE: String = "code"
    static let KEY_ACCESS_TOKEN: String = "access_token"
    static let KEY_EXPIRES_IN: String = "expires_in"
    static let KEY_ID_TOKEN: String = "id_token"
    static let KEY_SCOPE: String = "scope"

    private static let ARRAY_PARAMS: Array<String> = [
        KEY_REQUEST,
        KEY_ADDITIONAL_PARAMETERS,
        KEY_EXPIRES_AT,
        KEY_STATE,
        KEY_TOKEN_TYPE,
        KEY_AUTHORIZATION_CODE,
        KEY_ACCESS_TOKEN,
        KEY_EXPIRES_IN,
        KEY_ID_TOKEN,
        KEY_SCOPE
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(ARRAY_PARAMS)

    public let request: AuthorizationRequest
    public let state: String
    public let tokenType: String
    public let authorizationCode: String
    public let accessToken: String
    public let accessTokenExpirationTime: Int64
    public let idToken: String
    public let scope: String
    public let additionalParameters: Map<String, String>
    
    init(
        request: AuthorizationRequest,
        state: String,
        tokenType: String,
        authorizationCode: String,
        accessToken: String,
        accessTokenExpirationTime: Int64,
        idToken: String,
        scope: String,
        additionalParameters: Map<String, String>
    ) {
    	this.request = request
        this.state = state
        this.tokenType = tokenType
        this.authorizationCode = authorizationCode
        this.accessToken = accessToken
        this.accessTokenExpirationTime = accessTokenExpirationTime
        this.idToken = idToken
        this.scope = scope
        this.additionalParameters = additionalParameters
    }
    
    /**
     * 检查访问令牌是否已过期
     * @return 如果访问令牌已过期返回true，否则返回false
     */
    public func hasAccessTokenExpired(): Bool {
    	if (accessTokenExpirationTime < 0) {
    		return false
    	}
        if (SystemDateTime.getTime() > (accessTokenExpirationTime * MILLIS_PER_SECOND)) {
        	return false
        }
        return true
    }
    
    /**
     * 获取scope集合
     * @return scope集合
     */
    public func getScopeSet(): Set<String> {
    	return AsciiStringListUtil.stringToSet(scope)
    }

    /**
     * 创建令牌交换请求
     * @return TokenRequest对象
     */
    public func createTokenExchangeRequest(): TokenRequest {
        createTokenExchangeRequest(HashMap<String, String>())
    }

    /**
     * 创建令牌交换请求
     * @param additionalExchangeParameters 附加交换参数
     * @return TokenRequest对象
     * @throws IllegalStateException 当授权码不可用时抛出异常
     */
    public func createTokenExchangeRequest(additionalExchangeParameters: Map<String, String>): TokenRequest {
        if (authorizationCode.isEmpty()) {
        	throw IllegalStateException("authorizationCode not available for exchange request")
        }

        return TokenRequest_Builder(request.configuration, request.clientId)
            .setGrantType(GrantTypeValues.AUTHORIZATION_CODE)
            .setRedirectUri(request.redirectUri)
            .setCodeVerifier(request.codeVerifier)
            .setAuthorizationCode(authorizationCode)
            .setAdditionalParameters(additionalExchangeParameters)
            .setNonce(request.nonce)
            .build()
    }

    /**
     * 获取状态值
     * @return 状态值
     */
    public override func getState(): String {
        return state
    }

    /**
     * 将对象序列化为JSON字符串
     * @return JSON字符串
     */
    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    /**
     * 将对象序列化为JSON对象
     * @return JSON对象
     */
    public override func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, KEY_REQUEST, request.jsonSerialize())
        JsonUtil.putIfNotNull(json, KEY_STATE, state)
        JsonUtil.putIfNotNull(json, KEY_TOKEN_TYPE, tokenType)
        JsonUtil.putIfNotNull(json, KEY_AUTHORIZATION_CODE, authorizationCode)
        JsonUtil.putIfNotNull(json, KEY_ACCESS_TOKEN, accessToken)
        JsonUtil.putIfNotNull(json, KEY_EXPIRES_AT, accessTokenExpirationTime)
        JsonUtil.putIfNotNull(json, KEY_ID_TOKEN, idToken)
        JsonUtil.putIfNotNull(json, KEY_SCOPE, scope)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS,
                JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    /**
     * 从JSON对象反序列化为AuthorizationResponse对象
     * @param json JSON对象
     * @return AuthorizationResponse对象
     */
    public static func jsonDeserialize(json: JsonObject): AuthorizationResponse {
        return AuthorizationResponse(
            AuthorizationRequest.jsonDeserialize(json.get(KEY_REQUEST).getOrThrow().asObject()),
                JsonUtil.getStringIfDefined(json, KEY_STATE),
                JsonUtil.getStringIfDefined(json, KEY_TOKEN_TYPE),
                JsonUtil.getStringIfDefined(json, KEY_AUTHORIZATION_CODE),
                JsonUtil.getStringIfDefined(json, KEY_ACCESS_TOKEN),
                JsonUtil.getInt64IfDefined(json, KEY_EXPIRES_AT),
                JsonUtil.getStringIfDefined(json, KEY_ID_TOKEN),
                JsonUtil.getStringIfDefined(json, KEY_SCOPE),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS)
        )

    }

    /**
     * 从JSON字符串反序列化为AuthorizationResponse对象
     * @param jsonStr JSON字符串
     * @return AuthorizationResponse对象
     */
    public static func jsonDeserialize(jsonStr: String): AuthorizationResponse {
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }
}

public class AuthorizationResponse_Builder {
    private var mRequest: AuthorizationRequest
    private var mState: String = ""
    private var mTokenType: String = ""
    private var mAuthorizationCode: String = ""
    private var mAccessToken: String = ""
    private var mAccessTokenExpirationTime: Int64 = -1
    private var mIdToken: String = ""
    private var mScope: String = ""
    private var mAdditionalParameters: Map<String, String>

    public init(request: AuthorizationRequest) {
        mRequest = request
    	mAdditionalParameters = TreeMap<String, String>()
    }

    /**
     * 从URI构建AuthorizationResponse
     * @param uri URI对象
     * @return AuthorizationResponse_Builder对象
     */
    public func fromUri(uri: AuthUri): AuthorizationResponse_Builder {
        setState(uri.getQueryParameter(AuthorizationResponse.KEY_STATE))
        setTokenType(uri.getQueryParameter(AuthorizationResponse.KEY_TOKEN_TYPE))
        setAuthorizationCode(uri.getQueryParameter(AuthorizationResponse.KEY_AUTHORIZATION_CODE))
        setAccessToken(uri.getQueryParameter(AuthorizationResponse.KEY_ACCESS_TOKEN))
        setAccessTokenExpiresIn(UriUtil.getInt64QueryParameter(uri, AuthorizationResponse.KEY_EXPIRES_IN) ?? -1)
        setIdToken(uri.getQueryParameter(AuthorizationResponse.KEY_ID_TOKEN))
        setScope(uri.getQueryParameter(AuthorizationResponse.KEY_SCOPE))
        setAdditionalParameters(AdditionalParamsProcessor.extractAdditionalParams(uri, AuthorizationResponse.BUILT_IN_PARAMS))
        return this
    }

    /**
     * 设置状态值
     * @param state 状态值
     * @return AuthorizationResponse_Builder对象
     * @throws NoneValueException 当状态值为空时抛出异常
     */
    public func setState(state: String): AuthorizationResponse_Builder {
        if (state.isEmpty()) {
        	throw NoneValueException("state cannot be empty")
        }
    	mState = state
        return this
    }

    /**
     * 设置令牌类型
     * @param tokenType 令牌类型
     * @return AuthorizationResponse_Builder对象
     * @throws NoneValueException 当令牌类型为空时抛出异常
     */
    public func setTokenType(tokenType: String): AuthorizationResponse_Builder {
        if (tokenType.isEmpty()) {
        	throw NoneValueException("tokenType cannot be empty")
        }
        mTokenType = tokenType
        return this
    }

    /**
     * 设置授权码
     * @param authorizationCode 授权码
     * @return AuthorizationResponse_Builder对象
     * @throws NoneValueException 当授权码为空时抛出异常
     */
    public func setAuthorizationCode(authorizationCode: String): AuthorizationResponse_Builder {
        if (authorizationCode.isEmpty()) {
        	throw NoneValueException("authorizationCode cannot be empty")
        }
        mAuthorizationCode = authorizationCode
        return this
    }

    /**
     * 设置访问令牌
     * @param accessToken 访问令牌
     * @return AuthorizationResponse_Builder对象
     * @throws NoneValueException 当访问令牌为空时抛出异常
     */
    public func setAccessToken(accessToken: String): AuthorizationResponse_Builder {
        if (accessToken.isEmpty()) {
        	throw NoneValueException("accessToken cannot be empty")
        }
        mAccessToken = accessToken
        return this
    }

    /**
     * 设置访问令牌过期时间，相对于当前系统时间
     * @param expirationTime 过期时间, 单位秒
     * @return AuthorizationResponse_Builder对象
     */
    public func setAccessTokenExpiresIn(expirationTime: Int64): AuthorizationResponse_Builder {
        mAccessTokenExpirationTime = expirationTime * AuthorizationResponse.MILLIS_PER_SECOND + SystemDateTime.getTime()
        return this
    }

    /**
     * 设置访问令牌过期时间，具体的时间戳
     * @param expirationTime 过期时间
     * @return AuthorizationResponse_Builder对象
     */
    public func setAccessTokenExpirationTime(expirationTime: Int64): AuthorizationResponse_Builder {
        mAccessTokenExpirationTime = expirationTime
        return this
    }

    /**
     * 设置ID令牌
     * @param idToken ID令牌
     * @return AuthorizationResponse_Builder对象
     * @throws NoneValueException 当ID令牌为空时抛出异常
     */
    public func setIdToken(idToken: String): AuthorizationResponse_Builder {
        if (idToken.isEmpty()) {
        	throw NoneValueException("idToken cannot be empty")
        }
        mIdToken = idToken
        return this
    }

    /**
     * 设置作用域
     * @param scope 作用域
     * @return AuthorizationResponse_Builder对象
     */
    public func setScope(scope: String): AuthorizationResponse_Builder {
        if (scope.isEmpty()) {
        	mScope = ""
        } else {
        	setScopes(scope.split(" +", removeEmpty: true))
        }
        return this
    }

    /**
     * 设置作用域数组
     * @param scopes 作用域数组
     * @return AuthorizationResponse_Builder对象
     */
    public func setScopes(scopes: Array<String>): AuthorizationResponse_Builder {
        if (scopes.isEmpty()) {
        	mScope = ""
        } else {
        	mScope = AsciiStringListUtil.iterableToString(scopes)
        }
        return this
    }

    /**
     * 设置附加参数
     * @param additionalParameters 附加参数
     * @return AuthorizationResponse_Builder对象
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): AuthorizationResponse_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, AuthorizationResponse.BUILT_IN_PARAMS)
        return this
    }
    
    /**
     * 构建AuthorizationResponse对象
     * @return AuthorizationResponse对象
     */
    public func build(): AuthorizationResponse {
    	return AuthorizationResponse(
            mRequest,
            mState,
            mTokenType,
            mAuthorizationCode,
            mAccessToken,
            mAccessTokenExpirationTime,
            mIdToken,
            mScope,
            mAdditionalParameters)
    }

}