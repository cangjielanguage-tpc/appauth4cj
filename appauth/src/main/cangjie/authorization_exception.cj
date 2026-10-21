package appauth

import std.collection.Map
import std.collection.ArrayList
import std.collection.HashMap
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

public class AuthorizationException <: Exception {
	public static var EXTRA_EXCEPTION: String = "net.openid.appauth.AuthorizationException"
	public static var PARAM_ERROR: String = "error"
	public static var PARAM_ERROR_DESCRIPTION: String = "error_description"
	public static var PARAM_ERROR_URI: String = "error_uri"
	public static var TYPE_GENERAL_ERROR: Int64 = 0
	public static var TYPE_OAUTH_AUTHORIZATION_ERROR: Int64 = 1
	public static var TYPE_OAUTH_TOKEN_ERROR: Int64 = 2
	public static var TYPE_RESOURCE_SERVER_AUTHORIZATION_ERROR: Int64 = 3
	public static var TYPE_OAUTH_REGISTRATION_ERROR: Int64 = 4

    private static var KEY_TYPE: String = "type"
    private static var KEY_CODE: String = "code"
    private static var KEY_ERROR: String = "error"
    private static var KEY_ERROR_DESCRIPTION: String = "errorDescription"
    private static var KEY_ERROR_URI: String = "errorUri"

    private static var HASH_MULTIPLIER: Int64 = 31

    public static let GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT: AuthorizationException = AuthorizationException.generalEx(0, "Invalid discovery document")
    public static let GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW: AuthorizationException = AuthorizationException.generalEx(1, "User cancelled flow")
    public static let GENERAL_ERRORS_PROGRAM_CANCELED_AUTH_FLOW: AuthorizationException = AuthorizationException.generalEx(2, "Flow cancelled programmatically")
    public static let GENERAL_ERRORS_NETWORK_ERROR: AuthorizationException = AuthorizationException.generalEx(3, "Network error")
    public static let GENERAL_ERRORS_SERVER_ERROR: AuthorizationException = AuthorizationException.generalEx(4, "Server error")
    public static let GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR: AuthorizationException = AuthorizationException.generalEx(5, "JSON deserialization error")
    public static let GENERAL_ERRORS_TOKEN_RESPONSE_CONSTRUCTION_ERROR: AuthorizationException = AuthorizationException.generalEx(6, "Token response construction error")
    public static let GENERAL_ERRORS_INVALID_REGISTRATION_RESPONSE: AuthorizationException = AuthorizationException.generalEx(7, "Invalid registration response")
    public static let GENERAL_ERRORS_ID_TOKEN_PARSING_ERROR: AuthorizationException = AuthorizationException.generalEx(8, "Unable to parse ID Token")
    public static let GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR: AuthorizationException = AuthorizationException.generalEx(9, "Invalid ID Token")


    public static let AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST: AuthorizationException = AuthorizationException.authEx(1000, "invalid_request")
    public static let AUTHORIZATION_REQUEST_ERRORS_UNAUTHORIZED_CLIENT: AuthorizationException = AuthorizationException.authEx(1001, "unauthorized_client")
    public static let AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED: AuthorizationException = AuthorizationException.authEx(1002, "access_denied")
    public static let AUTHORIZATION_REQUEST_ERRORS_UNSUPPORTED_RESPONSE_TYPE: AuthorizationException = AuthorizationException.authEx(1003, "unsupported_response_type")
    public static let AUTHORIZATION_REQUEST_ERRORS_INVALID_SCOPE: AuthorizationException = AuthorizationException.authEx(1004, "invalid_scope")
    public static let AUTHORIZATION_REQUEST_ERRORS_SERVER_ERROR: AuthorizationException = AuthorizationException.authEx(1005, "server_error")
    public static let AUTHORIZATION_REQUEST_ERRORS_TEMPORARILY_UNAVAILABLE: AuthorizationException = AuthorizationException.authEx(1006, "temporarily_unavailable")
    public static let AUTHORIZATION_REQUEST_ERRORS_CLIENT_ERROR: AuthorizationException = AuthorizationException.authEx(1007, "")
    public static let AUTHORIZATION_REQUEST_ERRORS_OTHER: AuthorizationException = AuthorizationException.authEx(1008, "")
    public static let AUTHORIZATION_REQUEST_ERRORS_STATE_MISMATCH: AuthorizationException = AuthorizationException.generalEx(9, "Response state param did not match request state")

    static let arrAuthorizationRequestErrors: Array<AuthorizationException> = [
                        AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST,
                        AUTHORIZATION_REQUEST_ERRORS_UNAUTHORIZED_CLIENT,
                        AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED,
                        AUTHORIZATION_REQUEST_ERRORS_UNSUPPORTED_RESPONSE_TYPE,
                        AUTHORIZATION_REQUEST_ERRORS_INVALID_SCOPE,
                        AUTHORIZATION_REQUEST_ERRORS_SERVER_ERROR,
                        AUTHORIZATION_REQUEST_ERRORS_TEMPORARILY_UNAVAILABLE,
                        AUTHORIZATION_REQUEST_ERRORS_CLIENT_ERROR,
                        AUTHORIZATION_REQUEST_ERRORS_OTHER]
    static let arrayListAuthorizationRequestErrors: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(9)

    private static func ArrayListAdd(arrayList: ArrayList<AuthorizationException>, arr: Array<AuthorizationException>): ArrayList<AuthorizationException> {
        arrayList.add(all: arr)
        return arrayList
    }

    private static let AUTHORIZATION_REQUEST_ERRORS_STRING_TO_EXCEPTION: Map<String, AuthorizationException> = exceptionMapByString(ArrayListAdd(arrayListAuthorizationRequestErrors, arrAuthorizationRequestErrors))

    public static func byStringAuthorizationRequestErrors(error: String): AuthorizationException {
        var ex: AuthorizationException = AUTHORIZATION_REQUEST_ERRORS_OTHER
        try {
        	ex = AUTHORIZATION_REQUEST_ERRORS_STRING_TO_EXCEPTION.get(error).getOrThrow()
        } catch (e: NoneValueException) {
        	return AUTHORIZATION_REQUEST_ERRORS_OTHER
        }
        return ex
    }

    public static let TOKEN_REQUEST_ERRORS_INVALID_REQUEST: AuthorizationException = AuthorizationException.tokenEx(2000, "invalid_request")
    public static let TOKEN_REQUEST_ERRORS_INVALID_CLIENT: AuthorizationException = AuthorizationException.tokenEx(2001, "invalid_client")
    public static let TOKEN_REQUEST_ERRORS_INVALID_GRANT: AuthorizationException = AuthorizationException.tokenEx(2002, "invalid_grant")
    public static let TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT: AuthorizationException = AuthorizationException.tokenEx(2003, "unauthorized_client")
    public static let TOKEN_REQUEST_ERRORS_UNSUPPORTED_GRANT_TYPE: AuthorizationException = AuthorizationException.tokenEx(2004, "unsupported_grant_type")
    public static let TOKEN_REQUEST_ERRORS_INVALID_SCOPE: AuthorizationException = AuthorizationException.tokenEx(2005, "invalid_scope")
    public static let TOKEN_REQUEST_ERRORS_CLIENT_ERROR: AuthorizationException = AuthorizationException.tokenEx(2006, "")
    public static let TOKEN_REQUEST_ERRORS_OTHER: AuthorizationException = AuthorizationException.tokenEx(2007, "")

    static let arrTokenRequestErrors: Array<AuthorizationException> = [
                        TOKEN_REQUEST_ERRORS_INVALID_REQUEST,
                        TOKEN_REQUEST_ERRORS_INVALID_CLIENT,
                        TOKEN_REQUEST_ERRORS_INVALID_GRANT,
                        TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT,
                        TOKEN_REQUEST_ERRORS_UNSUPPORTED_GRANT_TYPE,
                        TOKEN_REQUEST_ERRORS_INVALID_SCOPE,
                        TOKEN_REQUEST_ERRORS_CLIENT_ERROR,
                        TOKEN_REQUEST_ERRORS_OTHER]
    static let arrayListTokenRequestErrors: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(9)

    private static let TOKEN_REQUEST_ERRORS_STRING_TO_EXCEPTION: Map<String, AuthorizationException> = exceptionMapByString(ArrayListAdd(arrayListTokenRequestErrors, arrTokenRequestErrors))

    public static func byStringTokenRequestErrors(error: String): AuthorizationException {
        var ex: AuthorizationException = TOKEN_REQUEST_ERRORS_OTHER
        try {
        	ex = TOKEN_REQUEST_ERRORS_STRING_TO_EXCEPTION.get(error).getOrThrow()
        } catch (e: NoneValueException) {
        	return TOKEN_REQUEST_ERRORS_OTHER
        }
        return ex
    }


    public static let REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST: AuthorizationException = AuthorizationException.registrationEx(4000, "invalid_request")
    public static let REGISTRATION_REQUEST_ERRORS_INVALID_REDIRECT_URI: AuthorizationException = AuthorizationException.registrationEx(4001, "invalid_redirect_uri")
    public static let REGISTRATION_REQUEST_ERRORS_INVALID_CLIENT_METADATA: AuthorizationException = AuthorizationException.registrationEx(4002, "invalid_client_metadata")
    public static let REGISTRATION_REQUEST_ERRORS_CLIENT_ERROR: AuthorizationException = AuthorizationException.registrationEx(4003, "")
    public static let REGISTRATION_REQUEST_ERRORS_OTHER: AuthorizationException = AuthorizationException.registrationEx(4004, "")

    static let arrRegistrationRequestErrors: Array<AuthorizationException> = [
                        REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST,
                        REGISTRATION_REQUEST_ERRORS_INVALID_REDIRECT_URI,
                        REGISTRATION_REQUEST_ERRORS_INVALID_CLIENT_METADATA,
                        REGISTRATION_REQUEST_ERRORS_CLIENT_ERROR,
                        REGISTRATION_REQUEST_ERRORS_OTHER]
    static let arrayListRegistrationRequestErrors: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(9)

    private static let REGISTRATION_REQUEST_ERRORS_STRING_TO_EXCEPTION: Map<String, AuthorizationException> = exceptionMapByString(ArrayListAdd(arrayListRegistrationRequestErrors, arrRegistrationRequestErrors))

    public static func byStringRegistrationRequestErrors(error: String): AuthorizationException {
        var ex: AuthorizationException = REGISTRATION_REQUEST_ERRORS_OTHER
        try {
        	ex = REGISTRATION_REQUEST_ERRORS_STRING_TO_EXCEPTION.get(error).getOrThrow()
        } catch (e: NoneValueException) {
        	return REGISTRATION_REQUEST_ERRORS_OTHER
        }
        return ex
    }


    public var typeValue: Int64
    public var code: Int64
    public var error: String
    public var errorDescription: String
    public var errorUri: ?AuthUri

    private static func generalEx(code: Int64, errorDescription: String): AuthorizationException {
        var uri:AuthUri = Uri_Builder().build()
        return AuthorizationException(TYPE_GENERAL_ERROR, code, "", errorDescription, uri);
    }

    private static func authEx(code: Int64, error: String): AuthorizationException {
        var uri:AuthUri = Uri_Builder().build()
        return AuthorizationException(
                TYPE_OAUTH_AUTHORIZATION_ERROR, code, error, "", uri);
    }

    private static func tokenEx(code: Int64, error: String): AuthorizationException {
        var uri:AuthUri = Uri_Builder().build()
        return AuthorizationException(
                TYPE_OAUTH_TOKEN_ERROR, code, error, "", uri);
    }

    private static func registrationEx(code: Int64, error: String): AuthorizationException {
        var uri:AuthUri = Uri_Builder().build()
        return AuthorizationException(
                TYPE_OAUTH_REGISTRATION_ERROR, code, error, "", uri);
    }

    init(typeValue: Int64, code: Int64, error: String, errorDescription: String, errorUri: ?AuthUri) {
        super(errorDescription)
        this.typeValue = typeValue;
        this.code = code;
        this.error = error;
        this.errorDescription = errorDescription;
        this.errorUri = errorUri;
    }

    public static func fromTemplate(ex: AuthorizationException): AuthorizationException {
        return AuthorizationException(
                ex.typeValue,
                ex.code,
                ex.error,
                ex.errorDescription,
                ex.errorUri)
    }

    public static func fromTemplate(ex: AuthorizationException, error: String): AuthorizationException {
        return AuthorizationException(
                ex.typeValue,
                ex.code,
                error,
                ex.errorDescription,
                ex.errorUri)
    }

    public static func fromOAuthTemplate(ex: AuthorizationException, errorOverride: String, errorDescriptionOverride: String, errorUriOverride: ?AuthUri): AuthorizationException {
        var errorOverrideTemp = errorOverride
        var errorDescriptionOverrideTemp = errorDescriptionOverride
        var errorUriOverrideTemp = errorUriOverride
        if (errorOverride.size == 0) {
        	errorOverrideTemp = ex.error
        }
        if (errorDescriptionOverride.size == 0) {
            errorDescriptionOverrideTemp = ex.errorDescription
        }
        errorUriOverrideTemp = ex.errorUri
        return AuthorizationException(
                ex.typeValue,
                ex.code,
                errorOverrideTemp,
                errorDescriptionOverrideTemp,
                errorUriOverrideTemp)
    }

    public static func fromJson(json: String): AuthorizationException {
        if (json.isEmpty()) {
            throw NoneValueException("json cannot be empty")
        }
        return fromJson(JsonValue.fromStr(json).asObject())
    }

    public static func fromJson(json: JsonObject): AuthorizationException {
        return AuthorizationException(Int64(json.get(KEY_TYPE).getOrThrow().asInt().getValue()), Int64(json.get(KEY_CODE).getOrThrow().asInt().getValue()), JsonUtil.getStringIfDefined(json, KEY_ERROR), JsonUtil.getStringIfDefined(json, KEY_ERROR_DESCRIPTION), JsonUtil.getUriIfDefined(json, KEY_ERROR_URI))
    }

    public func toJsonString(): String {
        return toJson().toString();
    }

    public func toJson(): JsonObject {
        var json = JsonObject()
        JsonUtil.put(json, KEY_TYPE, typeValue)
        JsonUtil.put(json, KEY_CODE, code)
        JsonUtil.putIfNotNull(json, KEY_ERROR, error)
        JsonUtil.putIfNotNull(json, KEY_ERROR_DESCRIPTION, errorDescription)
        JsonUtil.putIfNotNull(json, KEY_ERROR_URI, errorUri)
        return json
    }

    public static func exceptionMapByString(exceptions: ArrayList<AuthorizationException>): Map<String, AuthorizationException> {
        var map: Map<String, AuthorizationException> = HashMap<String, AuthorizationException>(exceptions.size)
        if (exceptions.size != 0) {
            for (i in 0..exceptions.size) {
                if (exceptions.get(i).getOrThrow().error != "") {
                    map.add(exceptions.get(i).getOrThrow().error, exceptions.get(i).getOrThrow());
                }
            }
        }
        return map
    }

    public func equals(obj: Object): Bool {
        if (!(obj is AuthorizationException)) {
            return false;
        }

        var other: AuthorizationException = (obj as AuthorizationException).getOrThrow()
        return this.typeValue == other.typeValue && this.code == other.code;
    }

    public func hashCode(): Int64 {
        return (HASH_MULTIPLIER * (HASH_MULTIPLIER + typeValue)) + code
    }

    public func toString(): String {
        return "AuthorizationException: " + toJsonString()
    }

}