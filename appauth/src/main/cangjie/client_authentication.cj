package appauth
import std.collection.Map

public interface ClientAuthentication {
    func getRequestHeaders(clientId: String): Map<String, String>
    func getRequestParameters(clientId: String): Map<String, String>
}