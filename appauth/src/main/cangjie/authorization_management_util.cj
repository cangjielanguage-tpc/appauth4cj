package appauth

import stdx.crypto.crypto.SecureRandom
import stdx.encoding.base64.toBase64String
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

public class AuthorizationManagementUtil {
    public static let STATE_LENGTH: Int64 = 16;
    public static let REQUEST_TYPE_AUTHORIZATION: String = "authorization";
    public static let REQUEST_TYPE_END_SESSION: String = "end_session";

    public static func generateRandomState(): String {
        let sr = SecureRandom()
        var random: Array<Byte> = Array<Byte>(STATE_LENGTH, repeat: 0)
        sr.nextBytes(random)
        return toBase64String(random)
    }

    public static func requestTypeFor(request: AuthorizationManagementRequest): ?String {
        if (request is AuthorizationRequest) {
            return REQUEST_TYPE_AUTHORIZATION
        }
        if (request is EndSessionRequest) {
            return REQUEST_TYPE_END_SESSION
        }
        return Option<String>.None
    }
}