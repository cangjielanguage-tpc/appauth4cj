package appauth

public class GrantTypeValues {
    /**
     * 用于交换授权码获取一个或多个令牌的授权类型。
     */
    public static let AUTHORIZATION_CODE: String = "authorization_code"

    /**
     * 获取访问令牌时使用的授权类型。
     */
    public static let IMPLICIT: String = "implicit"

    /**
     * 用于使用刷新令牌交换新令牌的授权类型。
     */
    public static let REFRESH_TOKEN: String = "refresh_token"
}