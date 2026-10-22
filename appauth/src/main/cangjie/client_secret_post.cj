package appauth

import std.collection.Map
import std.collection.HashMap

public class ClientSecretPost <: ClientAuthentication {
    public static let NAME: String = "client_secret_post"
    static let PARAM_CLIENT_ID: String = "client_id"
    static let PARAM_CLIENT_SECRET: String = "client_secret"

    private var mClientSecret: String

    public init(clientSecret: String) {
    	mClientSecret = clientSecret
    }

    public override func getRequestParameters(clientId: String): Map<String, String> {
    	var additionalParameters: Map<String, String> = HashMap<String, String>()
        additionalParameters.add(PARAM_CLIENT_ID, clientId)
        additionalParameters.add(PARAM_CLIENT_SECRET, mClientSecret)
        return additionalParameters
    }

    public override func getRequestHeaders(_: String): Map<String, String> {
        return HashMap<String, String>()
    }
}