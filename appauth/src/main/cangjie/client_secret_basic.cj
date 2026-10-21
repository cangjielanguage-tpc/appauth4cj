package appauth

import std.collection.Map
import std.collection.HashMap
import stdx.encoding.base64.toBase64String

public class ClientSecretBasic <: ClientAuthentication {
    public static let NAME: String = "client_secret_basic"

    static let PARAM_CLIENT_ID: String = "client_id"
    static let PARAM_CLIENT_SECRET: String = "client_secret"

    private var mClientSecret: String

    public init(clientSecret: String) {
    	mClientSecret = clientSecret
    }

    public override func getRequestParameters(clientId: String): Map<String, String> {
    	var encodedClientId: String = UriUtil.formUrlEncodeValue(clientId)
        var encodedClientSecret: String = UriUtil.formUrlEncodeValue(mClientSecret)
        var credentials: String = "${encodedClientId}:${encodedClientSecret}"
        var basicAuth: String = toBase64String(credentials.toArray())
        var headers = HashMap<String, String>()
        headers.add("Authorization", "Basic ${basicAuth}")
        return headers
    }

    public override func getRequestHeaders(_: String): Map<String, String> {
        return HashMap<String, String>()
    }
}