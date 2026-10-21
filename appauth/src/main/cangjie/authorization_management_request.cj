package appauth
import stdx.encoding.json.JsonObject

public interface AuthorizationManagementRequest {
    func jsonSerialize(): JsonObject
    func jsonSerializeString(): String
    func getState(): String
    func toUri(): AuthUri
}