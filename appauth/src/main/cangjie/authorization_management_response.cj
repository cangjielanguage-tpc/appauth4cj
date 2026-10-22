package appauth

import stdx.encoding.json.JsonObject

public abstract class AuthorizationManagementResponse {

    public func getState(): String

    /**
     * Produces a JSON representation of the request for persistent storage or local transmission
     * (e.g. between activities).
     */
    public func jsonSerialize(): JsonObject

    /**
     * Produces a JSON representation of the end session response for persistent storage or local
     * transmission (e.g. between activities). This method is just a convenience wrapper
     * for {@link #jsonSerialize()}, converting the JSON object to its string form.
     */
    public open func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }
}
