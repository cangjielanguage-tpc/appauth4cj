package appauth

import stdx.encoding.json
import stdx.encoding.json.JsonObject
internal import stdx.encoding.json.JsonValue

public class EndSessionResponse <: AuthorizationManagementResponse {

    public static let EXTRA_RESPONSE: String = "net.openid.appauth.EndSessionResponse"

    public static let KEY_REQUEST: String = "request"
    public static let KEY_STATE: String = "state"

    public var request: EndSessionRequest

    public var state: String

    public init(request: EndSessionRequest, state: String) {
        this.request = request
        this.state = state
    }

    public func getState(): String {
        return state
    }

    public func jsonSerialize(): JsonObject {
        let json = JsonObject()
        JsonUtil.put(json, KEY_REQUEST, request.jsonSerialize());
        JsonUtil.putIfNotNull(json, KEY_STATE, state);
        return json
    }


    public static func jsonDeserialize(json: JsonObject): EndSessionResponse {
        if (!json.containsKey(KEY_REQUEST)) {
            throw IllegalArgumentException(
                "authorization request not provided and not found in JSON");
        }
        return EndSessionResponse(
                EndSessionRequest.jsonDeserialize(json[KEY_REQUEST].asObject()),
                JsonUtil.getStringIfDefined(json, KEY_STATE));
    }

    public static func jsonDeserialize(jsonStr: String): EndSessionResponse {
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }
}

public class EndSessionResponse_Builder {
    private var mRequest: EndSessionRequest
    private var mState: String = ""

    public init(request: EndSessionRequest) {
        mRequest = request
    }

    public func fromUri(uri: AuthUri): EndSessionResponse_Builder {
        setState(uri.getQueryParameter(EndSessionResponse.KEY_STATE))
        return this
    }

    public func setRequest(request: EndSessionRequest): EndSessionResponse_Builder {
        mRequest = request
        return this
    }

    public func setState(state: String): EndSessionResponse_Builder {
        if (state.isEmpty()) {
        	throw  NoneValueException("state cannot be empty")
        } else {
        	mState = state
        }
        return this
    }

    public func build(): EndSessionResponse {
    	return EndSessionResponse(mRequest, mState)
    }
}