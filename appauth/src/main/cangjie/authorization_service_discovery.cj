package appauth

import std.collection.ArrayList
import stdx.encoding.json.JsonObject
import ohos.hilog.Hilog

public class AuthorizationServiceDiscovery {
    static let ISSUER: StringField = str("issuer")

    static let AUTHORIZATION_ENDPOINT: UriField = uri("authorization_endpoint")

    static let TOKEN_ENDPOINT: UriField = uri("token_endpoint")

    static let END_SESSION_ENDPOINT: UriField = uri("end_session_endpoint")

    static let USERINFO_ENDPOINT: UriField = uri("userinfo_endpoint")

    static let JWKS_URI: UriField = uri("jwks_uri")

    static let REGISTRATION_ENDPOINT: UriField = uri("registration_endpoint")

    static let SCOPES_SUPPORTED: StringListField = strList("scopes_supported")

    static let RESPONSE_TYPES_SUPPORTED: StringListField = strList("response_types_supported")

    static let RESPONSE_MODES_SUPPORTED: StringListField = strList("response_modes_supported")

    static let GRANT_TYPES_SUPPORTED: StringListField = strList("grant_types_supported", ["authorization_code", "implicit"])

    static let ACR_VALUES_SUPPORTED: StringListField = strList("acr_values_supported")

    static let SUBJECT_TYPES_SUPPORTED: StringListField = strList("subject_types_supported")

    static let ID_TOKEN_SIGNING_ALG_VALUES_SUPPORTED: StringListField = strList("id_token_signing_alg_values_supported")

    static let ID_TOKEN_ENCRYPTION_ALG_VALUES_SUPPORTED: StringListField = strList("id_token_encryption_enc_values_supported")

    static let ID_TOKEN_ENCRYPTION_ENC_VALUES_SUPPORTED: StringListField = strList("id_token_encryption_enc_values_supported")

    static let USERINFO_SIGNING_ALG_VALUES_SUPPORTED: StringListField = strList("userinfo_signing_alg_values_supported")

    static let USERINFO_ENCRYPTION_ALG_VALUES_SUPPORTED: StringListField = strList("userinfo_encryption_alg_values_supported")

    static let USERINFO_ENCRYPTION_ENC_VALUES_SUPPORTED: StringListField = strList("userinfo_encryption_enc_values_supported")

    static let REQUEST_OBJECT_SIGNING_ALG_VALUES_SUPPORTED: StringListField = strList("request_object_signing_alg_values_supported")

    static let REQUEST_OBJECT_ENCRYPTION_ALG_VALUES_SUPPORTED: StringListField = strList("request_object_encryption_alg_values_supported")

    static let REQUEST_OBJECT_ENCRYPTION_ENC_VALUES_SUPPORTED: StringListField = strList("request_object_encryption_enc_values_supported")

    static let TOKEN_ENDPOINT_AUTH_METHODS_SUPPORTED: StringListField = strList("token_endpoint_auth_methods_supported", ["client_secret_basic"])

    static let TOKEN_ENDPOINT_AUTH_SIGNING_ALG_VALUES_SUPPORTED: StringListField = strList("token_endpoint_auth_signing_alg_values_supported")

    static let DISPLAY_VALUES_SUPPORTED: StringListField = strList("display_values_supported")

    static let CLAIM_TYPES_SUPPORTED: StringListField = strList("claim_types_supported", ["normal"])

    static let CLAIMS_SUPPORTED: StringListField = strList("claims_supported")

    static let SERVICE_DOCUMENTATION: UriField = uri("service_documentation")

    static let CLAIMS_LOCALES_SUPPORTED: StringListField = strList("claims_locales_supported")

    static let UI_LOCALES_SUPPORTED: StringListField = strList("ui_locales_supported")

    static let CLAIMS_PARAMETER_SUPPORTED: BoolField = bool("claims_parameter_supported", false)

    static let REQUEST_PARAMETER_SUPPORTED: BoolField = bool("request_parameter_supported", false)

    static let REQUEST_URI_PARAMETER_SUPPORTED: BoolField = bool("request_uri_parameter_supported", true)

    static let REQUIRE_REQUEST_URI_REGISTRATION: BoolField = bool("require_request_uri_registration", false)

    static let OP_POLICY_URI: UriField = uri("op_policy_uri")

    static let OP_TOS_URI: UriField = uri("op_tos_uri")

    private static let MANDATORY_METADATA: Array<String> = [
        ISSUER.key,
        AUTHORIZATION_ENDPOINT.key,
        JWKS_URI.key,
        RESPONSE_TYPES_SUPPORTED.key,
        SUBJECT_TYPES_SUPPORTED.key,
        ID_TOKEN_SIGNING_ALG_VALUES_SUPPORTED.key]

    public var docJson: JsonObject

    public init(discoveryDoc: JsonObject) {
        this.docJson = discoveryDoc
        for (mandatory in MANDATORY_METADATA) {
            if (!this.docJson.containsKey(mandatory)) {
                throw MissingArgumentException(mandatory)
            }
        }
    }

    private func get<T>(field: Field<T>): ?T {

        return JsonUtil.get(docJson, field)
    }

    private func get<T>(field: ListField<T>): ArrayList<T> {
        return JsonUtil.get(docJson, field)
    }

    public func getIssuer(): String {
        var issue: ?String = get<String>(ISSUER)
        if (let Some(v) <- issue) {
        	return v
        }
        return ""
    }

    public func getAuthorizationEndpoint(): ?AuthUri {
        return get<AuthUri>(AUTHORIZATION_ENDPOINT)
    }

    public func getTokenEndpoint(): ?AuthUri {
        return get<AuthUri>(TOKEN_ENDPOINT)
    }

    public func getEndSessionEndpoint(): ?AuthUri {
        return get<AuthUri>(END_SESSION_ENDPOINT)
    }

    public func getUserinfoEndpoint(): ?AuthUri {
        return get<AuthUri>(USERINFO_ENDPOINT)
    }

    public func getJwksUri(): ?AuthUri {
        return get(JWKS_URI)
    }

    public func getRegistrationEndpoint(): ?AuthUri {
        return get(REGISTRATION_ENDPOINT)
    }

    public func getScopesSupported(): ArrayList<String> {
        return get<String>(SCOPES_SUPPORTED)
    }

    public func getResponseTypesSupported(): ArrayList<String> {
        return get(RESPONSE_TYPES_SUPPORTED)
    }

    public func getResponseModesSupported(): ArrayList<String> {
        return get(RESPONSE_MODES_SUPPORTED)
    }

    public func getGrantTypesSupported(): ArrayList<String> {
        return get(GRANT_TYPES_SUPPORTED)
    }

    public func getAcrValuesSupported(): ArrayList<String> {
        return get(ACR_VALUES_SUPPORTED)
    }

    public func getSubjectTypesSupported(): ArrayList<String> {
        return get(SUBJECT_TYPES_SUPPORTED)
    }

    public func getIdTokenSigningAlgorithmValuesSupported(): ArrayList<String> {
        return get(ID_TOKEN_SIGNING_ALG_VALUES_SUPPORTED)
    }

    public func getIdTokenEncryptionAlgorithmValuesSupported(): ArrayList<String> {
        return get(ID_TOKEN_ENCRYPTION_ALG_VALUES_SUPPORTED)
    }

    public func getIdTokenEncryptionEncodingValuesSupported(): ArrayList<String> {
        return get(ID_TOKEN_ENCRYPTION_ENC_VALUES_SUPPORTED)
    }

    public func getUserinfoSigningAlgorithmValuesSupported(): ArrayList<String> {
        return get(USERINFO_SIGNING_ALG_VALUES_SUPPORTED)
    }

    public func getUserinfoEncryptionAlgorithmValuesSupported(): ArrayList<String> {
        return get(USERINFO_ENCRYPTION_ALG_VALUES_SUPPORTED)
    }

    public func getUserinfoEncryptionEncodingValuesSupported(): ArrayList<String> {
        return get(USERINFO_ENCRYPTION_ENC_VALUES_SUPPORTED)
    }

    public func getRequestObjectSigningAlgorithmValuesSupported(): ArrayList<String> {
        return get(REQUEST_OBJECT_SIGNING_ALG_VALUES_SUPPORTED)
    }

    public func getRequestObjectEncryptionAlgorithmValuesSupported(): ArrayList<String> {
        return get(REQUEST_OBJECT_ENCRYPTION_ALG_VALUES_SUPPORTED)
    }

    public func getRequestObjectEncryptionEncodingValuesSupported(): ArrayList<String> {
        return get(REQUEST_OBJECT_ENCRYPTION_ENC_VALUES_SUPPORTED)
    }

    public func getTokenEndpointAuthMethodsSupported(): ArrayList<String> {
        return get(TOKEN_ENDPOINT_AUTH_METHODS_SUPPORTED)
    }

    public func getTokenEndpointAuthSigningAlgorithmValuesSupported(): ArrayList<String> {
        return get(TOKEN_ENDPOINT_AUTH_SIGNING_ALG_VALUES_SUPPORTED)
    }

    public func getDisplayValuesSupported(): ArrayList<String> {
        return get(DISPLAY_VALUES_SUPPORTED)
    }

    public func getClaimTypesSupported(): ArrayList<String> {
        return get(CLAIM_TYPES_SUPPORTED)
    }

    public func getClaimsSupported(): ArrayList<String> {
        return get(CLAIMS_SUPPORTED)
    }

    public func getServiceDocumentation(): ?AuthUri {
        return get(SERVICE_DOCUMENTATION)
    }

    public func getClaimsLocalesSupported(): ArrayList<String> {
        return get(CLAIMS_LOCALES_SUPPORTED)
    }

    public func getUiLocalesSupported(): ArrayList<String> {
        return get(UI_LOCALES_SUPPORTED)
    }

    public func isClaimsParameterSupported(): ?Bool {
        return get(CLAIMS_PARAMETER_SUPPORTED)
    }

    public func isRequestParameterSupported(): ?Bool {
        return get(REQUEST_PARAMETER_SUPPORTED)
    }

    public func isRequestUriParameterSupported(): ?Bool {
        return get(REQUEST_URI_PARAMETER_SUPPORTED)
    }

    public func requireRequestUriRegistration(): ?Bool {
        return get(REQUIRE_REQUEST_URI_REGISTRATION)
    }

    public func getOpPolicyUri(): ?AuthUri {
        return get(OP_POLICY_URI)
    }

    public func getOpTosUri(): ?AuthUri {
        return get(OP_TOS_URI)
    }

    private static func str(key: String): StringField {
        return StringField(key)
    }

    private static func uri(key: String): UriField {
        return UriField(key)
    }

    private static func strList(key: String): StringListField {
        return StringListField(key)
    }

    private static func strList(key: String, defaults: Array<String>): StringListField {
        return StringListField(key, ArrayList<String>(defaults))
    }

    private static func bool(key: String, defaultValue: Bool): BoolField {
        return BoolField(key, defaultValue)
    }
}

public class MissingArgumentException <: Exception {
    let mMissingField: String

    public init(field: String) {
        super("Missing mandatory configuration field: " + field)
        mMissingField = field
    }

    public func getMissingField(): String {
        return mMissingField
    }
}