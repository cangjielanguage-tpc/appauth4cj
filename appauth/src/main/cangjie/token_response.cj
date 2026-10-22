package appauth

import std.collection.HashSet
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonObject
import ohos.system_date_time.SystemDateTime
import std.collection.Set

public class TokenResponse {
    public static let TOKEN_TYPE_BEARER: String = "Bearer"
    public static let MILLIS_PER_SECOND: Int64 = 1000

    static let KEY_REQUEST: String = "request"
    static let KEY_EXPIRES_AT: String = "expires_at"
    static let KEY_TOKEN_TYPE: String = "token_type"
    static let KEY_ACCESS_TOKEN: String = "access_token"
    static let KEY_EXPIRES_IN: String = "expires_in"
    static let KEY_REFRESH_TOKEN: String = "refresh_token"
    static let KEY_ID_TOKEN: String = "id_token"
    static let KEY_SCOPE: String = "scope"
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"

    private static let PARAMS_ARRAY: Array<String> = [
            KEY_TOKEN_TYPE,
            KEY_ACCESS_TOKEN,
            KEY_EXPIRES_IN,
            KEY_REFRESH_TOKEN,
            KEY_ID_TOKEN,
            KEY_SCOPE
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)

    public let request: TokenRequest
    public let tokenType: String
    public let accessToken: String
    public let accessTokenExpirationTime: Int64
    public let idToken: String
    public let refreshToken: String
    public let scope: String
    public let additionalParameters: Map<String, String>

    init(
        request: TokenRequest,
        tokenType: String,
        accessToken: String,
        accessTokenExpirationTime: Int64,
        idToken: String,
        refreshToken: String,
        scope: String,
        additionalParameters: Map<String, String>
    ) {
    	this.request = request
        this.tokenType = tokenType
        this.accessToken = accessToken
        this.accessTokenExpirationTime = accessTokenExpirationTime
        this.idToken = idToken
        this.refreshToken = refreshToken
        this.scope = scope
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
     * 将对象序列化为JSON对象
     * @return JSON对象
     */
    public func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, KEY_REQUEST, request.jsonSerialize())
        JsonUtil.putIfNotNull(json, KEY_TOKEN_TYPE, tokenType)
        JsonUtil.putIfNotNull(json, KEY_ACCESS_TOKEN, accessToken)
        JsonUtil.putIfNotNull(json, KEY_EXPIRES_AT, accessTokenExpirationTime)
        JsonUtil.putIfNotNull(json, KEY_ID_TOKEN, idToken)
        JsonUtil.putIfNotNull(json, KEY_REFRESH_TOKEN, refreshToken)
        JsonUtil.putIfNotNull(json, KEY_SCOPE, scope)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS,
                JsonUtil.mapToJsonObject(additionalParameters))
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
     * 从JSON对象反序列化为TokenResponse对象
     * @param json JSON对象
     * @return TokenResponse对象
     * @throws IllegalArgumentException 当JSON中未提供token请求时抛出异常
     */
    public static func jsonDeserialize(json: JsonObject): TokenResponse {
        if (!json.containsKey(KEY_REQUEST)) {
        	throw IllegalArgumentException("token request not provided and not found in JSON")
        }

        return TokenResponse(
                TokenRequest.jsonDeserialize(json.get(KEY_REQUEST).getOrThrow().asObject()),
                JsonUtil.getStringIfDefined(json, KEY_TOKEN_TYPE),
                JsonUtil.getStringIfDefined(json, KEY_ACCESS_TOKEN),
                JsonUtil.getInt64IfDefined(json, KEY_EXPIRES_AT),
                JsonUtil.getStringIfDefined(json, KEY_ID_TOKEN),
                JsonUtil.getStringIfDefined(json, KEY_REFRESH_TOKEN),
                JsonUtil.getStringIfDefined(json, KEY_SCOPE),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    /**
     * 从JSON字符串反序列化为TokenResponse对象
     * @param jsonStr JSON字符串
     * @return TokenResponse对象
     * @throws NoneValueException 当JSON字符串为空时抛出异常
     */
    public static func jsonDeserialize(jsonStr: String): TokenResponse {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be null or empty")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }
}

public class TokenResponse_Builder {
    private var mRequest: TokenRequest
    private var mTokenType: String = ""
    private var mAccessToken: String = ""
    private var mAccessTokenExpirationTime: Int64 = -1
    private var mIdToken: String = ""
    private var mRefreshToken: String = ""
    private var mScope: String = ""
    private var mAdditionalParameters: Map<String, String>
    
    public init(request: TokenRequest) {
        mRequest = request
    	mAdditionalParameters = HashMap<String, String>()
    }

    /**
     * 从JSON字符串构建TokenResponse
     * @param jsonStr JSON字符串
     * @return TokenResponse_Builder对象
     */
    public func fromResponseJsonString(jsonStr: String): TokenResponse_Builder {
    	return fromResponseJson(JsonValue.fromStr(jsonStr).asObject())
    }

    /**
     * 从JSON对象构建TokenResponse
     * @param json JSON对象
     * @return TokenResponse_Builder对象
     */
    public func fromResponseJson(json: JsonObject): TokenResponse_Builder {
        setTokenType(JsonUtil.getString(json, TokenResponse.KEY_TOKEN_TYPE))
        setAccessToken(JsonUtil.getStringIfDefined(json, TokenResponse.KEY_ACCESS_TOKEN))
        setAccessTokenExpirationTime(JsonUtil.getInt64IfDefined(json, TokenResponse.KEY_EXPIRES_AT))
        if (json.containsKey(TokenResponse.KEY_EXPIRES_IN)) {
            setAccessTokenExpiresIn(json.get(TokenResponse.KEY_EXPIRES_IN).getOrThrow().asInt().getValue())
        }
        if (json.containsKey(TokenResponse.KEY_REFRESH_TOKEN)) {
        	setRefreshToken(JsonUtil.getStringIfDefined(json, TokenResponse.KEY_REFRESH_TOKEN))
        }
        setIdToken(JsonUtil.getStringIfDefined(json, TokenResponse.KEY_ID_TOKEN))
        setScope(JsonUtil.getStringIfDefined(json, TokenResponse.KEY_SCOPE))
        setAdditionalParameters(AdditionalParamsProcessor.extractAdditionalParams(json, TokenResponse.BUILT_IN_PARAMS))
        return this
    }

    /**
     * 设置请求
     * @param request TokenRequest对象
     * @return TokenResponse_Builder对象
     */
    public func setRequest(request: TokenRequest): TokenResponse_Builder {
        mRequest = request
        return this
    }

    /**
     * 设置令牌类型
     * @param tokenType 令牌类型
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当令牌类型为空时抛出异常
     */
    public func setTokenType(tokenType: String): TokenResponse_Builder {
        if (tokenType.isEmpty()) {
            throw NoneValueException("token type cannot be empty")
        } else {
            mTokenType = tokenType
        }
        return this
    }

    /**
     * 设置访问令牌
     * @param accessToken 访问令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当访问令牌为空时抛出异常
     */
    public func setAccessToken(accessToken: String): TokenResponse_Builder {
        if (accessToken.isEmpty()) {
            throw NoneValueException("access token cannot be empty if specified")
        } else {
            mAccessToken = accessToken
        }
        return this
    }

    /**
     * 设置访问令牌过期时间，相对于当前系统时间，单位s
     * @param expiresAt 过期时间
     * @return TokenResponse_Builder对象
     */
    public func setAccessTokenExpiresIn(expiresAt: Int64): TokenResponse_Builder {
        mAccessTokenExpirationTime = expiresAt * TokenResponse.MILLIS_PER_SECOND + SystemDateTime.getTime()
        return this
    }

    /**
     * 设置访问令牌过期时间，具体的时间戳
     * @param expiresAt 过期时间
     * @return TokenResponse_Builder对象
     */
    public func setAccessTokenExpirationTime(expiresAt: Int64): TokenResponse_Builder {
        mAccessTokenExpirationTime = expiresAt
        return this
    }

    /**
     * 设置ID令牌
     * @param idToken ID令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当ID令牌为空时抛出异常
     */
    public func setIdToken(idToken: String): TokenResponse_Builder {
        if (idToken.isEmpty()) {
            throw NoneValueException("id token cannot be empty")
        } else {
            mIdToken = idToken
        }
        return this
    }

    /**
     * 设置刷新令牌
     * @param refreshToken 刷新令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当刷新令牌为空时抛出异常
     */
    public func setRefreshToken(refreshToken: String): TokenResponse_Builder {
        if (refreshToken.isEmpty()) {
            throw NoneValueException("refresh token cannot be empty")
        } else {
            mRefreshToken = refreshToken
        }
        return this
    }

    /**
     * 设置作用域
     * @param scope 作用域
     * @return TokenResponse_Builder对象
     */
    public func setScope(scope: String): TokenResponse_Builder {
        setScopes(scope.split(" +"))
        return this
    }

    /**
     * 设置作用域数组
     * @param scopes 作用域数组
     * @return TokenResponse_Builder对象
     */
    public func setScopes(scopes: Array<String>): TokenResponse_Builder {
        mScope = AsciiStringListUtil.iterableToString(scopes)
        return this
    }

    /**
     * 设置附加参数
     * @param additionalParameters 附加参数
     * @return TokenResponse_Builder对象
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): TokenResponse_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, TokenResponse.BUILT_IN_PARAMS)
        return this
    }

    /**
     * 构建TokenResponse对象
     * @return TokenResponse对象
     */
    public func build(): TokenResponse {
        return TokenResponse(
                    mRequest,
                    mTokenType,
                    mAccessToken,
                    mAccessTokenExpirationTime,
                    mIdToken,
                    mRefreshToken,
                    mScope,
                    mAdditionalParameters)
    }
}