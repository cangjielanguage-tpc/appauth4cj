package appauth

import std.collection.HashSet
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonObject
import ohos.system_date_time.SystemDateTime

public class RegistrationResponse {
    public static let MILLIS_PER_SECOND: Int64 = 1000

    static let PARAM_CLIENT_ID: String = "client_id"
    static let PARAM_CLIENT_SECRET: String = "client_secret"
    static let PARAM_CLIENT_SECRET_EXPIRES_AT: String = "client_secret_expires_at"
    static let PARAM_REGISTRATION_ACCESS_TOKEN: String = "registration_access_token"
    static let PARAM_REGISTRATION_CLIENT_URI: String = "registration_client_uri"
    static let PARAM_CLIENT_ID_ISSUED_AT: String = "client_id_issued_at"
    static let PARAM_TOKEN_ENDPOINT_AUTH_METHOD: String = "token_endpoint_auth_method"

    static let KEY_REQUEST: String = "request"
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"

    private static let PARAMS_ARRAY: Array<String> = [
            PARAM_CLIENT_ID,
            PARAM_CLIENT_SECRET,
            PARAM_CLIENT_SECRET_EXPIRES_AT,
            PARAM_REGISTRATION_ACCESS_TOKEN,
            PARAM_REGISTRATION_CLIENT_URI,
            PARAM_CLIENT_ID_ISSUED_AT,
            PARAM_TOKEN_ENDPOINT_AUTH_METHOD
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)

    public let request: RegistrationRequest
    public let clientId: String
    public let clientIdIssuedAt: Int64
    public let clientSecret: String
    public let clientSecretExpiresAt: Int64
    public let registrationAccessToken: String
    public let registrationClientUri: Option<AuthUri>
    public let tokenEndpointAuthMethod: String
    public let additionalParameters: Map<String, String>

    init(
        request: RegistrationRequest,
        clientId: String,
        clientIdIssuedAt: Int64,
        clientSecret: String,
        clientSecretExpiresAt: Int64,
        registrationAccessToken: String,
        registrationClientUri: Option<AuthUri>,
        tokenEndpointAuthMethod: String,
        additionalParameters: Map<String, String>
    ) {
        this.request = request
        this.clientId = clientId
        this.clientIdIssuedAt = clientIdIssuedAt
        this.clientSecret = clientSecret
        this.clientSecretExpiresAt = clientSecretExpiresAt
        this.registrationAccessToken = registrationAccessToken
        this.registrationClientUri = registrationClientUri
        this.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        this.additionalParameters = additionalParameters
    }

    /**
     * 从JSON字符串创建RegistrationResponse实例
     *
     * @param request 注册请求对象
     * @param jsonStr 用于创建RegistrationResponse的JSON字符串
     * @return 根据JSON字符串构造的RegistrationResponse实例
     * @throws NoneValueException 如果输入字符串为空
     */
    public static func fromJson(request: RegistrationRequest, jsonStr: String): RegistrationResponse {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be null or empty")
        }
        return fromJson(request, JsonValue.fromStr(jsonStr).asObject())
    }

    /**
     * 从JSON对象创建RegistrationResponse实例
     *
     * @param request 注册请求对象
     * @param json 用于创建RegistrationResponse的JSON对象
     * @return 根据JSON对象构造的RegistrationResponse实例
     */
    public static func fromJson(request: RegistrationRequest, json: JsonObject): RegistrationResponse {
        return RegistrationResponse_Builder(request)
                .fromResponseJson(json)
                .build()
    }

    /**
     * 将RegistrationResponse序列化为JSON对象
     *
     * @return 表示RegistrationResponse的JsonObject
     */
    public func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, KEY_REQUEST, request.jsonSerialize())
        JsonUtil.put(json, PARAM_CLIENT_ID, clientId)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_ID_ISSUED_AT, clientIdIssuedAt)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_SECRET, clientSecret)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_SECRET_EXPIRES_AT, clientSecretExpiresAt)
        JsonUtil.putIfNotNull(json, PARAM_REGISTRATION_ACCESS_TOKEN, registrationAccessToken)
        JsonUtil.putIfNotNull(json, PARAM_REGISTRATION_CLIENT_URI, registrationClientUri)
        JsonUtil.putIfNotNull(json, PARAM_TOKEN_ENDPOINT_AUTH_METHOD, tokenEndpointAuthMethod)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS, JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    /**
     * 将RegistrationResponse序列化为JSON字符串
     *
     * @return RegistrationResponse的JSON字符串表示形式
     */
    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    /**
     * 从JSON对象反序列化RegistrationResponse
     *
     * @param json 用于反序列化的JsonObject
     * @return 根据JSON数据构造的RegistrationResponse实例
     * @throws IllegalArgumentException 如果JSON中缺少注册请求
     */
    public static func jsonDeserialize(json: JsonObject): RegistrationResponse {
        if (!json.containsKey(KEY_REQUEST)) {
            throw IllegalArgumentException("registration request not found in JSON");
        }
        return RegistrationResponse(
                RegistrationRequest.jsonDeserialize(json.get(KEY_REQUEST).getOrThrow().asObject()),
                JsonUtil.getString(json, PARAM_CLIENT_ID),
                JsonUtil.getInt64IfDefined(json, PARAM_CLIENT_ID_ISSUED_AT),
                JsonUtil.getStringIfDefined(json, PARAM_CLIENT_SECRET),
                JsonUtil.getInt64IfDefined(json, PARAM_CLIENT_SECRET_EXPIRES_AT),
                JsonUtil.getStringIfDefined(json, PARAM_REGISTRATION_ACCESS_TOKEN),
                JsonUtil.getUriIfDefined(json, PARAM_REGISTRATION_CLIENT_URI),
                JsonUtil.getStringIfDefined(json, PARAM_TOKEN_ENDPOINT_AUTH_METHOD),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    /**
     * 从JSON字符串反序列化RegistrationResponse
     *
     * @param jsonStr 用于反序列化的JSON字符串
     * @return 根据JSON字符串构造的RegistrationResponse实例
     * @throws NoneValueException 如果输入字符串为空
     */
    public static func jsonDeserialize(jsonStr: String): RegistrationResponse {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be null or empty")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }

    /**
     * 检查客户端密钥是否已过期
     *
     * @return 如果客户端密钥已过期则返回true，否则返回false
     */
    public func hasClientSecretExpired(): Bool {
    	if (clientSecretExpiresAt < 0) {
    		return false
    	}
        if (SystemDateTime.getTime() > (clientSecretExpiresAt * MILLIS_PER_SECOND)) {
        	return false
        }
        return true
    }
}

/**
 * 用于构造RegistrationResponse实例的构建器类
 */
public class RegistrationResponse_Builder {
    private var mRequest: RegistrationRequest
    private var mClientId: String = ""
    private var mClientIdIssuedAt: Int64 = -1
    private var mClientSecret: String = ""
    private var mClientSecretExpiresAt: Int64 = -1
    private var mRegistrationAccessToken: String = ""
    private var mRegistrationClientUri: Option<AuthUri> = Option<AuthUri>.None
    private var mTokenEndpointAuthMethod: String = ""
    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()
    
    /**
     * 构造一个新的RegistrationResponse_Builder
     *
     * @param request 注册请求对象
     */
    public init(request: RegistrationRequest) {
        mRequest = request
    }

    /**
     * 设置注册请求对象
     *
     * @param request 要设置的注册请求对象
     * @return 此构建器实例，用于方法链调用
     */
    public func setRequest(request: RegistrationRequest): RegistrationResponse_Builder {
        mRequest = request
        return this
    }

    /**
     * 设置客户端ID
     *
     * @param clientId 要设置的客户端ID
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果客户端ID为空
     */
    public func setClientId(clientId: String): RegistrationResponse_Builder {
        if (clientId.isEmpty()) {
        	throw NoneValueException("client ID cannot be null or empty")
        }
        mClientId = clientId
        return this
    }

    /**
     * 设置客户端ID颁发时间
     *
     * @param clientIdIssuedAt 要设置的客户端ID颁发时间
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientIdIssuedAt(clientIdIssuedAt: Int64): RegistrationResponse_Builder {
        mClientIdIssuedAt = clientIdIssuedAt
        return this
    }

    /**
     * 设置客户端密钥
     *
     * @param clientSecret 要设置的客户端密钥
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientSecret(clientSecret: String): RegistrationResponse_Builder {
        mClientSecret = clientSecret
        return this
    }

    /**
     * 设置客户端密钥过期时间
     *
     * @param clientSecretExpiresAt 要设置的客户端密钥过期时间
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientSecretExpiresAt(clientSecretExpiresAt: Int64): RegistrationResponse_Builder {
        mClientSecretExpiresAt = clientSecretExpiresAt
        return this
    }

    /**
     * 设置注册访问令牌
     *
     * @param registrationAccessToken 要设置的注册访问令牌
     * @return 此构建器实例，用于方法链调用
     */
    public func setRegistrationAccessToken(registrationAccessToken: String): RegistrationResponse_Builder {
        mRegistrationAccessToken = registrationAccessToken
        return this
    }

    /**
     * 设置令牌端点认证方法
     *
     * @param tokenEndpointAuthMethod 要设置的令牌端点认证方法
     * @return 此构建器实例，用于方法链调用
     */
    public func setTokenEndpointAuthMethod(tokenEndpointAuthMethod: String): RegistrationResponse_Builder {
        mTokenEndpointAuthMethod = tokenEndpointAuthMethod
        return this
    }

    /**
     * 设置注册客户端URI
     *
     * @param registrationClientUri 要设置的注册客户端URI
     * @return 此构建器实例，用于方法链调用
     */
    public func setRegistrationClientUri(registrationClientUri: Option<AuthUri>): RegistrationResponse_Builder {
        mRegistrationClientUri = registrationClientUri
        return this
    }

    /**
     * 设置附加参数
     *
     * @param additionalParameters 要设置的附加参数映射
     * @return 此构建器实例，用于方法链调用
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationResponse_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, RegistrationResponse.BUILT_IN_PARAMS)
        return this
    }

    /**
     * 构建RegistrationResponse实例
     *
     * @return 新的RegistrationResponse实例
     */
    public func build(): RegistrationResponse {
        return RegistrationResponse(
                    mRequest,
                    mClientId,
                    mClientIdIssuedAt,
                    mClientSecret,
                    mClientSecretExpiresAt,
                    mRegistrationAccessToken,
                    mRegistrationClientUri,
                    mTokenEndpointAuthMethod,
                    mAdditionalParameters)
    }

    /**
     * 从JSON字符串解析响应数据
     *
     * @param jsonStr 用于解析的JSON字符串
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果输入字符串为空
     */
    public func fromResponseJsonString(jsonStr: String): RegistrationResponse_Builder {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("json cannot be null or empty")
        }
        return fromResponseJson(JsonValue.fromStr(jsonStr).asObject())
    }

    /**
     * 从JSON对象解析响应数据
     *
     * @param json 用于解析的JSON对象
     * @return 此构建器实例，用于方法链调用
     * @throws IllegalArgumentException 如果JSON中缺少必需字段
     */
    public func fromResponseJson(json: JsonObject): RegistrationResponse_Builder {
        setClientId(JsonUtil.getString(json, RegistrationResponse.PARAM_CLIENT_ID))
        setClientIdIssuedAt(JsonUtil.getInt64IfDefined(json, RegistrationResponse.PARAM_CLIENT_ID_ISSUED_AT))
        
        if (json.containsKey(RegistrationResponse.PARAM_CLIENT_SECRET)) {
        	if (!json.containsKey(RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT)) {
                throw IllegalArgumentException("Missing mandatory registration field: ${RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT}")
        	}
            setClientSecret(json.get(RegistrationResponse.PARAM_CLIENT_SECRET).getOrThrow().asString().getValue())
            setClientSecretExpiresAt(json.get(RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT).getOrThrow().asInt().getValue())
        }
        if (json.containsKey(RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN) !=
            json.containsKey(RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI)) {
            var missingParameter: String = if (json.containsKey(RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN)) {
                RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI
            } else {
                RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN
            }
            throw IllegalArgumentException("Missing mandatory registration field: ${missingParameter}")
        }

        setRegistrationAccessToken(JsonUtil.getStringIfDefined(json, RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN))
        setRegistrationClientUri(JsonUtil.getUriIfDefined(json, RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI))
        setTokenEndpointAuthMethod(JsonUtil.getStringIfDefined(json, RegistrationResponse.PARAM_TOKEN_ENDPOINT_AUTH_METHOD))
        setAdditionalParameters(AdditionalParamsProcessor.extractAdditionalParams(json, RegistrationResponse.BUILT_IN_PARAMS))
        return this
    }
}