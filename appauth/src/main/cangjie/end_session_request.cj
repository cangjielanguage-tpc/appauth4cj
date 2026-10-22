package appauth

import std.collection.HashMap
import std.collection.HashSet
import std.collection.Set
import std.collection.Map
import stdx.encoding.json.JsonObject

public class EndSessionRequest<: AuthorizationManagementRequest {
    public static let PARAM_ID_TOKEN_HINT: String = "id_token_hint"
    public static let PARAM_POST_LOGOUT_REDIRECT_URI: String = "post_logout_redirect_uri"
    public static let PARAM_STATE: String = "state"
    public static let PARAM_UI_LOCALES: String = "ui_locales"

    public static let BUILT_IN_PARAMS: HashSet<String> = AdditionalParamsProcessor.builtInParams([PARAM_ID_TOKEN_HINT, PARAM_POST_LOGOUT_REDIRECT_URI, PARAM_STATE, PARAM_UI_LOCALES])

    private static let KEY_CONFIGURATION: String = "configuration"
    private static let KEY_ID_TOKEN_HINT: String = "id_token_hint"
    private static let KEY_POST_LOGOUT_REDIRECT_URI: String = "post_logout_redirect_uri"
    private static let KEY_STATE: String = "state"
    private static let KEY_UI_LOCALES: String = "ui_locales"
    private static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"

    var configuration: AuthorizationServiceConfiguration

    var idTokenHint: String

    var postLogoutRedirectUri: ?AuthUri

    var state: String

    var uiLocales: String

    var additionalParameters: Map<String, String>

    init(configuration: AuthorizationServiceConfiguration, idTokenHint: String, postLogoutRedirectUri: ?AuthUri, state: String, uiLocales: String, additionalParameters: Map<String, String>) {
        this.configuration = configuration
        this.idTokenHint = idTokenHint
        this.postLogoutRedirectUri = postLogoutRedirectUri
        this.state = state
        this.uiLocales = uiLocales
        this.additionalParameters = additionalParameters
    }

    public override func getState(): String {
        return state
    }

    public func getPostLogoutRedirectUri(): ?AuthUri {
        return postLogoutRedirectUri
    }

    public func getIdTokenHint(): ?String {
        return idTokenHint
    }

    public func getUiLocales(): Set<String> {
        return AsciiStringListUtil.stringToSet(uiLocales)
    }

    public func getAdditionalParameters(): Map<String, String> {
        return additionalParameters
    }

    public func toUri(): AuthUri {
        var uriBuilder = configuration.endSessionEndpoint.getOrThrow().buildUpon()

        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_ID_TOKEN_HINT, idTokenHint)
        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_STATE, state);
        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_UI_LOCALES, uiLocales);
        if (let Some(rUri) <- postLogoutRedirectUri) {
        	uriBuilder.appendQueryParameter(PARAM_POST_LOGOUT_REDIRECT_URI, rUri.toString())
        }
        var keys = additionalParameters.keys()
        for (key in keys) {
            uriBuilder.appendQueryParameter(key, additionalParameters.get(key).getOrThrow())
        }
        return uriBuilder.build()
    }

    public func jsonSerialize(): JsonObject {
        var json = JsonObject()
        JsonUtil.put(json, KEY_CONFIGURATION, configuration.toJson())
        JsonUtil.putIfNotNull(json, KEY_ID_TOKEN_HINT, idTokenHint)
        JsonUtil.putIfNotNull(json, KEY_POST_LOGOUT_REDIRECT_URI, postLogoutRedirectUri)
        JsonUtil.putIfNotNull(json, KEY_STATE, state)
        JsonUtil.putIfNotNull(json, KEY_UI_LOCALES, uiLocales)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS,
        JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    public static func jsonDeserialize(json: JsonObject): EndSessionRequest {
    	return EndSessionRequest(
                AuthorizationServiceConfiguration.fromJson(json[KEY_CONFIGURATION].asObject()),
                JsonUtil.getStringIfDefined(json, KEY_ID_TOKEN_HINT),
                JsonUtil.getUriIfDefined(json, KEY_POST_LOGOUT_REDIRECT_URI),
                JsonUtil.getStringIfDefined(json, KEY_STATE),
                JsonUtil.getStringIfDefined(json, KEY_UI_LOCALES),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    public static func jsonDeserialize(jsonStr: String): EndSessionRequest {
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }
}

public class EndSessionRequest_Builder {

    private var mConfiguration: AuthorizationServiceConfiguration

    private var mIdTokenHint: String = ""

    private var mPostLogoutRedirectUri: ?AuthUri = None

    private var mState: String = ""

    private var mUiLocales: String = ""

    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()

    public init(configuration: AuthorizationServiceConfiguration) {
        mConfiguration = configuration
        setState(AuthorizationManagementUtil.generateRandomState())
    }

    public func setAuthorizationServiceConfiguration(configuration: AuthorizationServiceConfiguration): EndSessionRequest_Builder {
        mConfiguration = configuration
        return this
    }

    public func setIdTokenHint(idTokenHint: String): EndSessionRequest_Builder {
        if (idTokenHint.isEmpty()) {
        	throw NoneValueException("idTokenHint cannot be empty")
        } else {
        	mIdTokenHint = idTokenHint
        }
    	return this
    }

    public func setPostLogoutRedirectUri(postLogoutRedirectUri: AuthUri): EndSessionRequest_Builder {
        mPostLogoutRedirectUri = postLogoutRedirectUri
        return this
    }

    public func setState(state: String): EndSessionRequest_Builder {
        if (state.isEmpty()) {
        	throw NoneValueException("state cannot be empty")
        } else {
        	mState = state
        }
    	return this
    }

    public func setUiLocales(uiLocales: String): EndSessionRequest_Builder {
        if (uiLocales.isEmpty()) {
        	throw NoneValueException("uiLocales cannot be empty")
        } else {
        	mUiLocales = uiLocales
        }
    	return this
    }

    public func setUiLocalesValues(uiLocalesValues: Array<String>): EndSessionRequest_Builder {
        if (uiLocalesValues.isEmpty()) {
        	throw NoneValueException("uiLocales cannot be empty")
        } else {
        	mUiLocales = AsciiStringListUtil.iterableToString(uiLocalesValues)
        }
        return this
    }

    public func setAdditionalParameters(additionalParameters: Map<String, String>): EndSessionRequest_Builder {
        var tmpMap = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, EndSessionRequest.BUILT_IN_PARAMS)
        mAdditionalParameters.add(all: tmpMap)
    	return this
    }

    public func build(): EndSessionRequest {
        return EndSessionRequest(
            mConfiguration,
            mIdTokenHint,
            mPostLogoutRedirectUri,
            mState,
            mUiLocales,
            mAdditionalParameters)
    }
}