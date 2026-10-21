/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import std.collection.HashMap
import stdx.encoding.json.*
import appauth.AuthorizationServiceDiscovery
import appauth.AuthUri
import appauth.AuthorizationServiceConfiguration
import appauth.EndSessionRequest_Builder
import appauth.TokenRequest_Builder


public let TEST_CLIENT_ID: String = "test_client_id"
public let TEST_STATE: String = "$TAT3"
public let TEST_NONCE: String = "NONC3"
public let TEST_APP_SCHEME: String = "com.test.app"
public let TEST_APP_REDIRECT_URI: AuthUri = AuthUri.parse(TEST_APP_SCHEME + ":/oidc_callback")
public let TEST_SCOPE: String = "openid email"
public let TEST_IDP_AUTH_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/authorize")
public let TEST_IDP_TOKEN_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/token")
public let TEST_IDP_REGISTRATION_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/token")

public let TEST_CODE_VERIFIER: String = "0123456789_0123456789_0123456789_0123456789"
public let TEST_AUTH_CODE: String = "zxcvbnmjk"
public let TEST_ACCESS_TOKEN: String = "aaabbbccc"
public let TEST_ACCESS_TOKEN_EXPIRATION_TIME: Int64 = 120000 // two minutes
public let TEST_ISSUER: String = "https://test.issuer"
public let TEST_ID_TOKEN: String = "token"

public let TEST_REFRESH_TOKEN: String = "asdfghjkl"
public let TEST_CLIENT_SECRET_EXPIRES_AT: Int64 = 78
public let TEST_CLIENT_SECRET: String = "test_client_secret"
public let TEST_EMAIL_ADDRESS: String = "test@example.com"

let TEST_AUTHORIZATION_ENDPOINT: String = "http://test.openid.com/o/oauth/auth"
let TEST_TOKEN_ENDPOINT: String = "http://test.openid.com/o/oauth/token"
let TEST_USERINFO_ENDPOINT: String = "http://test.openid.com/o/oauth/userinfo"
let TEST_REGISTRATION_ENDPOINT: String = "http://test.openid.com/o/oauth/register"
let TEST_END_SESSION_ENDPOINT: String = "http://test.openid.com/o/oauth/logout"
let TEST_JWKS_URI: String = "http://test.openid.com/o/oauth/jwks"
let TEST_RESPONSE_TYPES_SUPPORTED: String = "[\"code\", \"token\"]"
let TEST_SUBJECT_TYPES_SUPPORTED: String = "[\"public\"]"
let TEST_ID_TOKEN_SIGNING_ALG_VALUES: String = "[\"RS256\"]"
let TEST_SCOPES_SUPPORTED: String = "[\"openid\", \"profile\"]"
let TEST_TOKEN_ENDPOINT_AUTH_METHODS: String = "[\"client_secret_post\", \"client_secret_basic\"]"
let TEST_CLAIMS_SUPPORTED: String = "[\"aud\", \"exp\"]"

let postLogoutRedirectUri=AuthUri.parse("http://test.openid.com/o/oauth/postLogoutRedirectUri")
let authorizationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/authorizationEndpoint")
let tokenEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/tokenEndpoint")
let registrationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/registrationEndpoint")
let discoveryDoc:AuthUri=AuthUri.parse("https://testidp.example.com/discoveryDoc")
let endSessionEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/endSessionEndpoint")

public let TEST_JSON: String = "{\n"
        + " \"issuer\": \"" + TEST_ISSUER + "\",\n"
        + " \"authorization_endpoint\": \"" + TEST_AUTHORIZATION_ENDPOINT + "\",\n"
        + " \"token_endpoint\": \"" + TEST_TOKEN_ENDPOINT + "\",\n"
        + " \"userinfo_endpoint\": \"" + TEST_USERINFO_ENDPOINT + "\",\n"
        + " \"end_session_endpoint\": \"" + TEST_END_SESSION_ENDPOINT + "\",\n"
        + " \"registration_endpoint\": \"" + TEST_REGISTRATION_ENDPOINT + "\",\n"
        + " \"jwks_uri\": \"" + TEST_JWKS_URI + "\",\n"
        + " \"response_types_supported\": " + TEST_RESPONSE_TYPES_SUPPORTED + ",\n"
        + " \"subject_types_supported\": " + TEST_SUBJECT_TYPES_SUPPORTED + ",\n"
        + " \"id_token_signing_alg_values_supported\": "
        + TEST_ID_TOKEN_SIGNING_ALG_VALUES + ",\n"
        + " \"scopes_supported\": " + TEST_SCOPES_SUPPORTED + ",\n"
        + " \"token_endpoint_auth_methods_supported\": "
        + TEST_TOKEN_ENDPOINT_AUTH_METHODS + ",\n"
        + " \"claims_supported\": " + TEST_CLAIMS_SUPPORTED + "\n"
        + "}"

public func getAuthorizationServiceConfiguration():AuthorizationServiceConfiguration{
    var authorizationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/authorize")
    var tokenEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/token")
//    var registrationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/regist")
//    var endSessionEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/end")
//    return AuthorizationServiceConfiguration(authorizationEndpoint,tokenEndpoint,registrationEndpoint,endSessionEndpoint)
    return AuthorizationServiceConfiguration(authorizationEndpoint,tokenEndpoint)
}

public func getAuthorizationServiceConfigurationWithEnd():AuthorizationServiceConfiguration{
    var authorizationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/authorize")
    var tokenEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/token")
    var registrationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/regist")
    var endSessionEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/end")
    return AuthorizationServiceConfiguration(authorizationEndpoint,tokenEndpoint,registrationEndpoint,endSessionEndpoint)
}

public func getEndSessionRequest_Builder(configuration:AuthorizationServiceConfiguration):EndSessionRequest_Builder{
    return EndSessionRequest_Builder(configuration)
}

public func getTokenRequest_Builder(configuration:AuthorizationServiceConfiguration, clientId: String):TokenRequest_Builder{
    var trb=TokenRequest_Builder(configuration,clientId)
    trb.setAuthorizationCode("AuthorizationCode")
    trb.setGrantType("GrantType")
    trb.setRefreshToken("RefreshToken")
    return trb
}

public func getAuthorizationServiceDiscovery():AuthorizationServiceDiscovery{
    var jsonData:HashMap<String, JsonValue>=HashMap<String, JsonValue>([("issuer",JsonString("issuer")),
                                                    ("authorization_endpoint",JsonString("authorization_endpoint")),
                                                    ("jwks_uri",JsonString("jwks_uri")),
                                                    ("response_types_supported",JsonString("response_types_supported")),
                                                    ("subject_types_supported",JsonString("subject_types_supported")),
                                                    ("id_token_signing_alg_values_supported",JsonString("id_token_signing_alg_values_supported"))])
    var json:JsonObject=JsonObject(jsonData)
    return AuthorizationServiceDiscovery(json)
}