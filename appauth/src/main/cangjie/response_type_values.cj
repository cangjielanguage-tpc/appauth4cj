package appauth

public class ResponseTypeValues {
    /**
     * 用于请求授权码。
     */
    public static let CODE: String = "code"

    /**
     * 通过隐式授权请求访问令牌。
     */
    public static let TOKEN: String = "token"

    /**
     * 用于请求OpenID Connect ID令牌。"
     */
    public static let ID_TOKEN: String = "id_token"
}