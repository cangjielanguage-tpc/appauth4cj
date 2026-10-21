package appauth

import std.collection.HashMap
import std.collection.Map

public class NoClientAuthentication <: ClientAuthentication {
    public static let NAME: String = "none"
    public static let INSTANCE: NoClientAuthentication = NoClientAuthentication()

    private NoClientAuthentication() {}

    public override func getRequestHeaders(_: String): Map<String, String> {
        return HashMap<String, String>()
    }

    public override func getRequestParameters(clientId: String): Map<String, String> {
        var parameters = HashMap<String, String>()
        parameters.add(TokenRequest.PARAM_CLIENT_ID, clientId)
        return parameters
    }
}