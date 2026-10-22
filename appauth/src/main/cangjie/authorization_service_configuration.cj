package appauth

import stdx.encoding.json.JsonObject
import ohos.hilog.Hilog
import ohos.net.http.*

public class AuthorizationServiceConfiguration {
    public static let WELL_KNOWN_PATH: String = ".well-known"
    public static let OPENID_CONFIGURATION_RESOURCE: String = "openid-configuration"
    public static let KEY_AUTHORIZATION_ENDPOINT: String = "authorizationEndpoint"
    public static let KEY_TOKEN_ENDPOINT: String = "tokenEndpoint"
    public static let KEY_REGISTRATION_ENDPOINT: String = "registrationEndpoint"
    public static let KEY_DISCOVERY_DOC: String = "discoveryDoc"
    public static let KEY_END_SESSION_ENPOINT: String = "endSessionEndpoint"

    public var authorizationEndpoint: ?AuthUri = Option<AuthUri>.None

    public var tokenEndpoint: ?AuthUri = Option<AuthUri>.None

    public var endSessionEndpoint: ?AuthUri = Option<AuthUri>.None

    public var registrationEndpoint: ?AuthUri = Option<AuthUri>.None

    public var discoveryDoc: ?AuthorizationServiceDiscovery = Option<AuthorizationServiceDiscovery>.None

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri) {
        this(authorizationEndpoint, tokenEndpoint, Option<AuthUri>.None)
    }

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri) {
        this(authorizationEndpoint, tokenEndpoint, registrationEndpoint, Option<AuthUri>.None)
    }

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri, endSessionEndpoint: ?AuthUri) {
        this.authorizationEndpoint = authorizationEndpoint
        this.tokenEndpoint = tokenEndpoint
        this.registrationEndpoint = registrationEndpoint
        this.endSessionEndpoint = endSessionEndpoint
        this.discoveryDoc = Option<AuthorizationServiceDiscovery>.None
    }

    public init(discoveryDoc: AuthorizationServiceDiscovery) {
        this.discoveryDoc = discoveryDoc
        this.authorizationEndpoint = discoveryDoc.getAuthorizationEndpoint()
        this.tokenEndpoint = discoveryDoc.getTokenEndpoint()
        this.registrationEndpoint = discoveryDoc.getRegistrationEndpoint()
        this.endSessionEndpoint = discoveryDoc.getEndSessionEndpoint()
    }

    public func toJson(): JsonObject {
        let json = JsonObject()
        JsonUtil.put(json, KEY_AUTHORIZATION_ENDPOINT, authorizationEndpoint().toString())
        JsonUtil.put(json, KEY_TOKEN_ENDPOINT, tokenEndpoint().toString())
        if (let Some(regist) <- registrationEndpoint) {
            JsonUtil.put(json, KEY_REGISTRATION_ENDPOINT, regist.toString())
        }
        if (let Some(endpoint) <- endSessionEndpoint) {
            JsonUtil.put(json, KEY_END_SESSION_ENPOINT, endpoint.toString())
        }
        if ( let Some(doc) <- discoveryDoc) {
            JsonUtil.put(json, KEY_DISCOVERY_DOC, doc.docJson)
        }
        return json
    }

    public func toJsonString(): String {
        return toJson().toString()
    }

    public static func fromJson(json: JsonObject): AuthorizationServiceConfiguration {
        if (json.containsKey(KEY_DISCOVERY_DOC)) {
            try {
                let discoveryDoc = AuthorizationServiceDiscovery(json[KEY_DISCOVERY_DOC].asObject())
                return AuthorizationServiceConfiguration(discoveryDoc)
            } catch (ex: Exception) {
                throw Exception("发现文档中缺少必需字段")
            }
        } else {
            if (!json.containsKey(KEY_AUTHORIZATION_ENDPOINT)) {
                throw IllegalArgumentException("缺少 authorizationEndpoint")
            }
            if (!json.containsKey(KEY_TOKEN_ENDPOINT)) {
                throw IllegalArgumentException("缺少 tokenEndpoint")
            }
            return AuthorizationServiceConfiguration(
                JsonUtil.getUri(json, KEY_AUTHORIZATION_ENDPOINT),
                JsonUtil.getUri(json, KEY_TOKEN_ENDPOINT),
                JsonUtil.getUriIfDefined(json, KEY_REGISTRATION_ENDPOINT),
                JsonUtil.getUriIfDefined(json, KEY_END_SESSION_ENPOINT))
        }
    }

    public static func fromJson(jsonStr: String): AuthorizationServiceConfiguration{
        return AuthorizationServiceConfiguration.fromJson(JsonValue.fromStr(jsonStr).asObject())
    }

    public static func fetchFromUrl(openIdConnectDiscoveryUri: AuthUri, callback: (?AuthorizationServiceConfiguration, ?AuthorizationException) -> Unit): Unit {
        ConfigurationRetrievalTask(openIdConnectDiscoveryUri, callback).executeAsync()
    }
}

class ConfigurationRetrievalTask {
    private var mUri: AuthUri
    private var mCallback: (?AuthorizationServiceConfiguration, ?AuthorizationException) -> Unit

    init(
        uri: AuthUri,
        callback: (?AuthorizationServiceConfiguration, ?AuthorizationException) -> Unit
    ) {
        mUri = uri
        mCallback = callback
    }

    func executeAsync(): Unit {
        let httpRequest = createHttp()
        let option = HttpRequestOptions(
            method: RequestMethod.GET,
            expectDataType: HttpDataType.STRING,
            usingCache: true,
            readTimeout: 60000,
            connectTimeout: 60000
        )

        var requestString = mUri.toString()
        httpRequest.request(requestString, { err, resp =>
            if (let Some(e) <- err) {
                Hilog.error(0, "ConfigurationRetrievalTask","exception: ${e.message}")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR,
                    "Failed to complete exchange request")
                mCallback(Option<AuthorizationServiceConfiguration>.None, ex)
                return
            }

            if (let Some(r) <- resp) {
                var responseCode = r.responseCode.getValue()
                var responseString = r.result.toString()
                if (responseCode == 200) {
                    var responseJson = JsonValue.fromStr(responseString).asObject()
                    var discovery = AuthorizationServiceDiscovery(responseJson)
                    var config = AuthorizationServiceConfiguration(discovery)
                    mCallback(config, Option<AuthorizationException>.None)
                } else {
                    var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR,
                    "response code is not 200")
                    mCallback(Option<AuthorizationServiceConfiguration>.None, ex)
                }
            } else {
                Hilog.error(0, "ConfigurationRetrievalTask", "resp is none")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR,
                    "resp is none")
                mCallback(Option<AuthorizationServiceConfiguration>.None, ex)
                return
            }
            httpRequest.destroy()
        }, options: option)
    }
}