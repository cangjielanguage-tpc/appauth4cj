package appauth

import std.collection.HashSet
import std.collection.ArrayList
import stdx.encoding.json.JsonObject
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonValue

public class RegistrationRequest {
    public static let APPLICATION_TYPE_NATIVE: String = "native"

    static let PARAM_REDIRECT_URIS: String = "redirect_uris"
    static let PARAM_RESPONSE_TYPES: String = "response_types"
    static let PARAM_GRANT_TYPES: String = "grant_types"
    static let PARAM_APPLICATION_TYPE: String = "application_type"
    static let PARAM_SUBJECT_TYPE: String = "subject_type"
    static let PARAM_JWKS_URI: String = "jwks_uri"
    static let PARAM_JWKS: String = "jwks"
    static let PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD: String = "token_endpoint_auth_method"
    private static let PARAMS_ARRAY: Array<String> = [
            PARAM_REDIRECT_URIS,
            PARAM_RESPONSE_TYPES,
            PARAM_GRANT_TYPES,
            PARAM_APPLICATION_TYPE,
            PARAM_SUBJECT_TYPE,
            PARAM_JWKS_URI,
            PARAM_JWKS,
            PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"
    static let KEY_CONFIGURATION: String = "configuration"

    public static let SUBJECT_TYPE_PAIRWISE: String = "pairwise"
    public static let SUBJECT_TYPE_PUBLIC: String = "public"

    public let configuration: AuthorizationServiceConfiguration
    public let redirectUris: ArrayList<AuthUri>
    public let applicationType: String
    public let responseTypes: ArrayList<String>
    public let grantTypes: ArrayList<String>
    public let subjectType: String
    public let jwksUri: Option<AuthUri>
    public let jwks: JsonObject
    public let tokenEndpointAuthenticationMethod: String
    public let additionalParameters: Map<String, String>

    init(
        configuration: AuthorizationServiceConfiguration,
        redirectUris: ArrayList<AuthUri>,
        responseTypes: ArrayList<String>,
        grantTypes: ArrayList<String>,
        subjectType: String,
        jwksUri: Option<AuthUri>,
        jwks: JsonObject,
        tokenEndpointAuthenticationMethod: String,
        additionalParameters: Map<String, String>
    ) {
        this.configuration = configuration
        this.redirectUris = redirectUris
        this.responseTypes = responseTypes
        this.grantTypes = grantTypes
        this.subjectType = subjectType
        this.jwksUri = jwksUri
        this.jwks = jwks
        this.tokenEndpointAuthenticationMethod = tokenEndpointAuthenticationMethod
        this.additionalParameters = additionalParameters
        this.applicationType = APPLICATION_TYPE_NATIVE
    }

    /**
     * 将RegistrationRequest转换为JSON字符串表示形式
     *
     * @return 表示RegistrationRequest的JSON字符串
     */
    public func toJsonString(): String {
    	var json: JsonObject = JsonObject()
        var keys = additionalParameters.keys()
        for (key in keys) {
        	var value = additionalParameters.get(key).getOrThrow()
            JsonUtil.put(json, key, value)
        }
        return json.toString()
    }

    /**
     * 将RegistrationRequest序列化为JSON对象
     *
     * @return 表示RegistrationRequest的JsonObject
     */
    public func jsonSerialize(): JsonObject {
        var json: JsonObject = jsonSerializeParams()
        JsonUtil.put(json, KEY_CONFIGURATION, configuration.toJson())
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS, JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    /**
     * 将RegistrationRequest序列化为JSON字符串
     *
     * @return RegistrationRequest的JSON字符串表示形式
     */
    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    /**
     * 将请求参数序列化为JSON对象
     *
     * @return 包含序列化参数的JsonObject
     */
    public func jsonSerializeParams(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, PARAM_REDIRECT_URIS, JsonUtil.toJsonArray(redirectUris.toArray()))
        JsonUtil.put(json, PARAM_APPLICATION_TYPE, applicationType)
        JsonUtil.put(json, PARAM_RESPONSE_TYPES, JsonUtil.toJsonArray(responseTypes.toArray()))
        JsonUtil.put(json, PARAM_GRANT_TYPES, JsonUtil.toJsonArray(grantTypes.toArray()))
        JsonUtil.putIfNotNull(json, PARAM_SUBJECT_TYPE, subjectType)
        JsonUtil.putIfNotNull(json, PARAM_JWKS_URI, jwksUri)
        JsonUtil.putIfNotNull(json, PARAM_JWKS, jwks)
        JsonUtil.putIfNotNull(json, PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD,
                tokenEndpointAuthenticationMethod)
        return json
    }

    /**
     * 从JSON对象反序列化RegistrationRequest
     *
     * @param json 用于反序列化的JsonObject
     * @return 根据JSON数据构造的RegistrationRequest实例
     */
    public static func jsonDeserialize(json: JsonObject): RegistrationRequest {
        return RegistrationRequest(
            AuthorizationServiceConfiguration.fromJson(json.get(KEY_CONFIGURATION).getOrThrow().toString()),
            JsonUtil.getUriList(json, PARAM_REDIRECT_URIS),
            JsonUtil.getStringListIfDefined(json, PARAM_RESPONSE_TYPES),
            JsonUtil.getStringListIfDefined(json, PARAM_GRANT_TYPES),
            JsonUtil.getStringIfDefined(json, PARAM_SUBJECT_TYPE),
            JsonUtil.getUriIfDefined(json, PARAM_JWKS_URI),
            JsonUtil.getJsonObjectIfDefined(json, PARAM_JWKS),
            JsonUtil.getStringIfDefined(json, PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD),
            JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    /**
     * 从JSON字符串反序列化RegistrationRequest
     *
     * @param jsonStr 用于反序列化的JSON字符串
     * @return 根据JSON字符串构造的RegistrationRequest实例
     * @throws NoneValueException 如果输入字符串为空
     */
    public static func jsonDeserialize(jsonStr: String): RegistrationRequest  {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be empty")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }

}

/**
 * 用于构造RegistrationRequest实例的构建器类
 */
public class RegistrationRequest_Builder {
    private var mConfiguration: AuthorizationServiceConfiguration
    private var mRedirectUris: ArrayList<AuthUri>
    private var mResponseTypes: ArrayList<String> = ArrayList<String>()
    private var mGrantTypes: ArrayList<String> = ArrayList<String>()
    private var mSubjectType: String = ""
    private var mJwksUri: Option<AuthUri> = Option<AuthUri>.None
    private var mJwks: JsonObject = JsonObject()
    private var mTokenEndpointAuthenticationMethod: String = ""
    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()

    /**
     * 构造一个新的RegistrationRequest_Builder
     *
     * @param configuration 授权服务配置
     * @param redirectUri 重定向URI列表
     * @throws NoneValueException 如果redirectUri为空
     */
    public init(configuration: AuthorizationServiceConfiguration, redirectUri: ArrayList<AuthUri>) {
    	mConfiguration = configuration
        if (redirectUri.isEmpty()) {
        	throw NoneValueException("redirectUriValues cannot be null")
        }
        mRedirectUris = redirectUri
    }

    /**
     * 设置授权服务配置
     *
     * @param configuration 要设置的授权服务配置
     * @return 此构建器实例，用于方法链调用
     */
    public func setConfiguration(configuration: AuthorizationServiceConfiguration): RegistrationRequest_Builder {
        mConfiguration = configuration
        return this
    }

    /**
     * 设置重定向URI
     *
     * @param redirectUri 要设置的重定向URI列表
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果redirectUri为空
     */
    public func name(redirectUri: ArrayList<AuthUri>): RegistrationRequest_Builder {
        if (redirectUri.isEmpty()) {
        	throw NoneValueException("redirectUriValues cannot be null")
        }
        mRedirectUris = redirectUri
        return this
    }

    /**
     * 设置响应类型
     *
     * @param responseTypeValues 要设置的响应类型列表
     * @return 此构建器实例，用于方法链调用
     */
    public func setResponseTypeValues(responseTypeValues: ArrayList<String>): RegistrationRequest_Builder {
        mResponseTypes = responseTypeValues
        return this
    }

    /**
     * 设置授权类型
     *
     * @param grantTypeValues 要设置的授权类型列表
     * @return 此构建器实例，用于方法链调用
     */
    public func setGrantTypeValues(grantTypeValues: ArrayList<String>): RegistrationRequest_Builder {
        mGrantTypes = grantTypeValues
        return this
    }

    /**
     * 设置主题类型
     *
     * @param subjectType 要设置的主题类型
     * @return 此构建器实例，用于方法链调用
     */
    public func setSubjectType(subjectType: String): RegistrationRequest_Builder {
        mSubjectType = subjectType
        return this
    }

    /**
     * 设置JWKS URI
     *
     * @param jwksUri 要设置的JWKS URI
     * @return 此构建器实例，用于方法链调用
     */
    public func setJwksUri(jwksUri: AuthUri): RegistrationRequest_Builder {
        mJwksUri = jwksUri
        return this
    }

    /**
     * 设置JWKS
     *
     * @param jwks 要设置的JWKS JsonObject
     * @return 此构建器实例，用于方法链调用
     */
    public func setJwks(jwks: JsonObject): RegistrationRequest_Builder {
        mJwks = jwks
        return this
    }

    /**
     * 设置令牌端点认证方法
     *
     * @param tokenEndpointAuthenticationMethod 要设置的令牌端点认证方法
     * @return 此构建器实例，用于方法链调用
     */
    public func setTokenEndpointAuthenticationMethod(tokenEndpointAuthenticationMethod: String): RegistrationRequest_Builder {
        mTokenEndpointAuthenticationMethod = tokenEndpointAuthenticationMethod
        return this
    }

    /**
     * 设置附加参数
     *
     * @param additionalParameters 要设置的附加参数映射
     * @return 此构建器实例，用于方法链调用
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationRequest_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, RegistrationRequest.BUILT_IN_PARAMS)
        return this
    }

    /**
     * 使用配置的参数构建RegistrationRequest实例
     *
     * @return 新的RegistrationRequest实例
     */
    public func build(): RegistrationRequest {
    	return RegistrationRequest(
                    mConfiguration,
                    mRedirectUris,
                    mResponseTypes,
                    mGrantTypes,
                    mSubjectType,
                    mJwksUri,
                    mJwks,
                    mTokenEndpointAuthenticationMethod,
                    mAdditionalParameters)
    }
}