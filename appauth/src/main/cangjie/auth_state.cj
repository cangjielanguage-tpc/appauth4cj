package appauth

import std.collection.ArrayList
import std.collection.Set
import stdx.encoding.json.JsonException
import ohos.system_date_time.SystemDateTime
import ohos.hilog.Hilog
import ohos.base.AppLog
import std.collection.Map
import std.sync.ReentrantMutex
import std.collection.HashMap
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

public class AuthState {
    public static let MILLIS_PER_SECOND: Int64 = 1000
    public static let EXPIRY_TIME_TOLERANCE_MS: Int64 = 60000 // 60s，在令牌剩余时间小于60s时，视为已过期

    private static let KEY_CONFIG: String = "config"
    private static let KEY_REFRESH_TOKEN: String = "refreshToken"
    private static let KEY_SCOPE: String = "scope"
    private static let KEY_LAST_AUTHORIZATION_RESPONSE: String = "lastAuthorizationResponse"
    private static let KEY_LAST_TOKEN_RESPONSE: String = "mLastTokenResponse"
    private static let KEY_AUTHORIZATION_EXCEPTION: String = "mAuthorizationException"
    private static let KEY_LAST_REGISTRATION_RESPONSE: String = "lastRegistrationResponse"

    private var mRefreshToken: String = ""
    private var mScope: String = ""
    private var mConfig: Option<AuthorizationServiceConfiguration> = Option<AuthorizationServiceConfiguration>.None
    private var mLastAuthorizationResponse: Option<AuthorizationResponse> = Option<AuthorizationResponse>.None
    private var mLastTokenResponse: Option<TokenResponse> = Option<TokenResponse>.None
    private var mLastRegistrationResponse: Option<RegistrationResponse> = Option<RegistrationResponse>.None
    private var mAuthorizationException: Option<AuthorizationException> = Option<AuthorizationException>.None

    private var mPendingActionsSyncObject: ReentrantMutex = ReentrantMutex()

    private var mPendingActions: ArrayList<AuthStateAction> = ArrayList<AuthStateAction>()
    private var mNeedsTokenRefreshOverride: Bool = false

    public init() {}

    public init(config: AuthorizationServiceConfiguration) {
        mConfig = config
    }

    public init(authResponse: ?AuthorizationResponse, authError: ?AuthorizationException) {
        if (authResponse.isNone() && authError.isNone()) {
        	throw IllegalArgumentException("exactly one of authResponse or authError should be non-null")
        }
        mPendingActions = ArrayList<AuthStateAction>()
        update(authResponse, authError)
    }

    public init(regResponse: ?RegistrationResponse) {
        update(regResponse)
    }

    public init(authResponse: ?AuthorizationResponse, tokenResponse: ?TokenResponse, authException: ?AuthorizationException) {
        this(authResponse, Option<AuthorizationException>.None)
        update(tokenResponse, authException)
    }

    public func getRefreshToken(): String {
        return mRefreshToken
    }

    public func getScope(): String {
        return mScope
    }

    public func getScopeSet(): Set<String> {
        return AsciiStringListUtil.stringToSet(mScope)
    }

    public func getLastAuthorizationResponse(): Option<AuthorizationResponse> {
        return mLastAuthorizationResponse
    }

    public func getLastTokenResponse(): Option<TokenResponse> {
        return mLastTokenResponse
    }

    public func getLastRegistrationResponse(): Option<RegistrationResponse> {
        return mLastRegistrationResponse
    }

    public func getAuthorizationServiceConfiguration(): Option<AuthorizationServiceConfiguration> {
        if (mLastAuthorizationResponse.isSome()) {
            return mLastAuthorizationResponse.getOrThrow().request.configuration
        }
        return mConfig
    }

    public func getAccessToken(): String {
        if (mAuthorizationException.isSome()) {
            return ""
        }
        if (mLastTokenResponse.isSome() && mLastTokenResponse.getOrThrow().accessToken != "") {
            return mLastTokenResponse.getOrThrow().accessToken
        }
        if (mLastAuthorizationResponse.isSome()) {
            return mLastAuthorizationResponse.getOrThrow().accessToken
        }
        return ""
    }

    public func getAccessTokenExpirationTime(): Int64 {
        if (mAuthorizationException.isSome()) {
            return -1
        }
        if (mLastTokenResponse.isSome() && mLastTokenResponse.getOrThrow().accessToken != "") {
            return mLastTokenResponse.getOrThrow().accessTokenExpirationTime
        }
        if (mLastAuthorizationResponse.isSome() && mLastAuthorizationResponse.getOrThrow().accessToken != "") {
            return mLastAuthorizationResponse.getOrThrow().accessTokenExpirationTime
        }
        return -1
    }

    public func getIdToken(): String {
        if (mAuthorizationException.isSome()) {
            return ""
        }
        if (mLastTokenResponse.isSome() && mLastTokenResponse.getOrThrow().idToken != "") {
            return mLastTokenResponse.getOrThrow().idToken
        }
        if (mLastAuthorizationResponse.isSome()) {
            return mLastAuthorizationResponse.getOrThrow().idToken
        }
        return ""
    }

    public func getParsedIdToken(): Option<IdToken> {
        var stringToken: String = getIdToken()
        if (stringToken.isEmpty()) {
            return Option<IdToken>.None
        } else {
            try {
            	return IdToken.from(stringToken)
            } catch (ex: IllegalArgumentException | JsonException) {
            	return Option<IdToken>.None
            }
        }
    }

    public func getClientSecret(): String {
        if (mLastRegistrationResponse.isSome()) {
        	return mLastRegistrationResponse.getOrThrow().clientSecret
        }
        return ""
    }

    public func getClientSecretExpirationTime(): Int64 {
        if (mLastRegistrationResponse.isSome()) {
        	return mLastRegistrationResponse.getOrThrow().clientSecretExpiresAt
        }
        return -1
    }

    public func isAuthorized(): Bool {
        var hasAccessToken: Bool = getAccessToken() != ""
        var hasIdToken: Bool = getIdToken() != ""
        return mAuthorizationException.isNone() && (hasAccessToken || hasIdToken)
    }

    public func getAuthorizationException(): Option<AuthorizationException> {
        return mAuthorizationException
    }

    public func getNeedsTokenRefresh(time!: Int64 = -1): Bool {
        if (mNeedsTokenRefreshOverride) {
            return true
        }

        if (getAccessTokenExpirationTime() == -1) {
            return getAccessToken() == ""
        }
        var expirationTime = getAccessTokenExpirationTime()
        if (time != -1) {
        	return expirationTime <= time + EXPIRY_TIME_TOLERANCE_MS
        } else {
        	return expirationTime <= SystemDateTime.getTime() + EXPIRY_TIME_TOLERANCE_MS
        }
    }

    public func setNeedsTokenRefresh(needsTokenRefresh: Bool): Unit {
        mNeedsTokenRefreshOverride = needsTokenRefresh
    }

    public func hasClientSecretExpired(): Bool {
        if (getClientSecretExpirationTime() == -1) {
            return false
        }
        if (getClientSecretExpirationTime() == 0) {
        	return false
        }
        return getClientSecretExpirationTime() * MILLIS_PER_SECOND <= SystemDateTime.getTime()
    }

    public func update(authResponse: ?AuthorizationResponse, authException: ?AuthorizationException): Unit {
        if (authResponse.isNone() && authException.isNone()) {
        	throw IllegalArgumentException("exactly one of authResponse or authError should be non-null")
        }
        
        if (authException.isSome()) {
        	if (authException.getOrThrow().typeValue == AuthorizationException.TYPE_OAUTH_AUTHORIZATION_ERROR) {
        		mAuthorizationException = authException
        	}
            return
        }

        mLastAuthorizationResponse = authResponse
        mConfig = None
        mLastTokenResponse = None
        mRefreshToken = ""
        mAuthorizationException = None

        mScope = if (authResponse.getOrThrow().scope != "") {
        	authResponse.getOrThrow().scope
        } else {
            authResponse.getOrThrow().request.scope
        }
    }

    public func update(tokenResponse: ?TokenResponse, authException: ?AuthorizationException): Unit {
        if (tokenResponse.isNone() && authException.isNone()) {
        	throw IllegalArgumentException("exactly one of tokenResponse or authError should be non-null")
        }
        if (mAuthorizationException.isSome()) {
            mAuthorizationException = None
        }
        if (authException.isSome()) {
        	if (authException.getOrThrow().typeValue == AuthorizationException.TYPE_OAUTH_TOKEN_ERROR) {
        		mAuthorizationException = authException
        	}
            return
        }
        mLastTokenResponse = tokenResponse
        if (tokenResponse.getOrThrow().scope != "") {
            mScope = tokenResponse.getOrThrow().scope
        }
        if (tokenResponse.getOrThrow().refreshToken != "") {
            mRefreshToken = tokenResponse.getOrThrow().refreshToken
        }
    }

    public func update(regResponse: ?RegistrationResponse): Unit {
        mLastRegistrationResponse = regResponse
        mConfig = getAuthorizationServiceConfiguration()
        mRefreshToken = ""
        mScope = ""
        mLastAuthorizationResponse = None
        mLastTokenResponse = None
        mAuthorizationException = None
    }

    public func performActionWithFreshTokens(
        service: ?AuthorizationService,
        action: ?AuthStateAction
    ): Unit {
        performActionWithFreshTokens(
                service,
                NoClientAuthentication.INSTANCE,
                HashMap<String, String>(),
                action)
    }

    public func performActionWithFreshTokens(
        service: ?AuthorizationService,
        clientAuth: ?ClientAuthentication,
        action: ?AuthStateAction
    ): Unit {
        performActionWithFreshTokens(
                service,
                clientAuth,
                HashMap<String, String>(),
                action)
    }

    public func performActionWithFreshTokens(
        service: ?AuthorizationService,
        refreshTokenAdditionalParams: Map<String, String>,
        action: ?AuthStateAction
    ): Unit {
        try {
        	performActionWithFreshTokens(
                service,
                getClientAuthentication(),
                refreshTokenAdditionalParams,
                action)
        } catch (ex: IllegalArgumentException) {
        	action.getOrThrow().execute("", "", AuthorizationException.fromTemplate(AuthorizationException.TOKEN_REQUEST_ERRORS_CLIENT_ERROR))
        }
    }

    public func performActionWithFreshTokens(
        service: ?AuthorizationService,
        clientAuth: ?ClientAuthentication,
        refreshTokenAdditionalParams: Map<String, String>,
        action: ?AuthStateAction
    ): Unit {
        if (service.isNone()) {
            throw NoneValueException("service cannot be none")
        }

        if (clientAuth.isNone()) {
            throw NoneValueException("client authentication cannot be none")
        }

        if (action.isNone()) {
            throw NoneValueException("action cannot be none")
        }
        
        if (!getNeedsTokenRefresh()) {
        	action.getOrThrow().execute(getAccessToken(), getIdToken(), Option<AuthorizationException>.None)
            return
        }

        synchronized(mPendingActionsSyncObject) {
            mPendingActions.add(action.getOrThrow())
        }

        var callBack = { response: ?TokenResponse, ex: ?AuthorizationException =>
            update(response, ex)

			var accessToken = ""
            var idToken = ""

            if (ex.isNone()) {
            	mNeedsTokenRefreshOverride = false
                accessToken = getAccessToken()
                idToken = getIdToken()
            }

            var actionsToProcess = ArrayList<AuthStateAction>()

            synchronized (mPendingActionsSyncObject) {
                actionsToProcess.add(all: mPendingActions)
                mPendingActions.clear()
            }

            for (action in actionsToProcess) {
            	action.execute(accessToken, idToken, ex)
            }

            return false
		}
        service.getOrThrow().performTokenRequest(createTokenRefreshRequest(refreshTokenAdditionalParams), callBack)
    }

    public func createTokenRefreshRequest(): TokenRequest {
        return createTokenRefreshRequest(HashMap<String, String>())
    }

    public func createTokenRefreshRequest(additionalParameters: Map<String, String>): TokenRequest {
        if (mRefreshToken.isEmpty()) {
        	throw IllegalStateException("No refresh token available for refresh request")
        }
        
        if (mLastAuthorizationResponse.isNone()) {
        	throw IllegalStateException("No authorization configuration available for refresh request")
        }

        return TokenRequest_Builder(mLastAuthorizationResponse.getOrThrow().request.configuration,
            mLastAuthorizationResponse.getOrThrow().request.clientId)
                .setGrantType(GrantTypeValues.REFRESH_TOKEN)
                .setScope("")
                .setRefreshToken(mRefreshToken)
                .setAdditionalParameters(additionalParameters)
                .build()
    }

    public func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.putIfNotNull(json, KEY_REFRESH_TOKEN, mRefreshToken)
        JsonUtil.putIfNotNull(json, KEY_SCOPE, mScope)

        if (mConfig.isSome()) {
            JsonUtil.put(json, KEY_CONFIG, mConfig.getOrThrow().toJson())
        }

        if (mAuthorizationException.isSome()) {
            JsonUtil.put(json, KEY_AUTHORIZATION_EXCEPTION, mAuthorizationException.getOrThrow().toJson())
        }

        if (mLastAuthorizationResponse.isSome()) {
            JsonUtil.put(json, KEY_LAST_AUTHORIZATION_RESPONSE,
                    mLastAuthorizationResponse.getOrThrow().jsonSerialize())
        }

        if (mLastTokenResponse.isSome()) {
            JsonUtil.put(json, KEY_LAST_TOKEN_RESPONSE,
                    mLastTokenResponse.getOrThrow().jsonSerialize())
        }

        if (mLastRegistrationResponse.isSome()) {
            JsonUtil.put(json, KEY_LAST_REGISTRATION_RESPONSE,
                    mLastRegistrationResponse.getOrThrow().jsonSerialize())
        }
        return json
    }

    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    public static func jsonDeserialize(json: JsonObject): AuthState {
        var state: AuthState = AuthState()
        state.mRefreshToken = JsonUtil.getStringIfDefined(json, KEY_REFRESH_TOKEN)
        state.mScope = JsonUtil.getStringIfDefined(json, KEY_SCOPE)
        if (json.containsKey(KEY_CONFIG)) {
            state.mConfig = AuthorizationServiceConfiguration.fromJson(json.get(KEY_CONFIG).getOrThrow().asObject())
        }
        if (json.containsKey(KEY_AUTHORIZATION_EXCEPTION)) {
            state.mAuthorizationException = AuthorizationException.fromJson(json.get(KEY_AUTHORIZATION_EXCEPTION).getOrThrow().asObject())
        }

        if (json.containsKey(KEY_LAST_AUTHORIZATION_RESPONSE)) {
            state.mLastAuthorizationResponse = AuthorizationResponse.jsonDeserialize(
                json.get(KEY_LAST_AUTHORIZATION_RESPONSE).getOrThrow().asObject())
        }

        if (json.containsKey(KEY_LAST_TOKEN_RESPONSE)) {
            state.mLastTokenResponse = TokenResponse.jsonDeserialize(
                json.get(KEY_LAST_TOKEN_RESPONSE).getOrThrow().asObject())
        }

        if (json.containsKey(KEY_LAST_REGISTRATION_RESPONSE)) {
            state.mLastRegistrationResponse = RegistrationResponse.jsonDeserialize(
                json.get(KEY_LAST_REGISTRATION_RESPONSE).getOrThrow().asObject())
        }
        return state
    }

    public static func jsonDeserialize(jsonStr: String): AuthState {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be empty")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }

    public func getClientAuthentication(): ClientAuthentication {
        if (getClientSecret().isEmpty()) {
        	return NoClientAuthentication.INSTANCE
        } else if (mLastRegistrationResponse.isNone() || mLastRegistrationResponse.getOrThrow().tokenEndpointAuthMethod.isEmpty()) {
        	return ClientSecretBasic(getClientSecret())
        }

        var method: String = mLastRegistrationResponse.getOrThrow().tokenEndpointAuthMethod
        if (ClientSecretBasic.NAME == method) {
        	return ClientSecretBasic(getClientSecret())
        } else if (ClientSecretPost.NAME == method) {
        	return ClientSecretPost(getClientSecret())
        } else if ("none" == method){
        	return NoClientAuthentication.INSTANCE
        } else {
            throw IllegalArgumentException("UnsupportedAuthenticationMethod: ${method}")
        }
    }
}

public interface AuthStateAction {
    func execute(accessToken: String, idToken: String, ex: ?AuthorizationException): Unit
}
