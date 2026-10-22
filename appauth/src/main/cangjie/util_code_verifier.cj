package appauth

import std.regex.Regex
import std.regex.RegexOption
import stdx.crypto.crypto.SecureRandom
import stdx.crypto.digest.SHA256
import std.crypto.digest.digest
import charset4cj.charset.Charsets
import ohos.hilog.Hilog

public class CodeVerifierUtil {
    /**
     * code verifier的最小允许长度。
     *
     * @see "Proof Key for Code Exchange by OAuth Public Clients (RFC 7636), Section 4.1
     */
    public static let MIN_CODE_VERIFIER_LENGTH: Int64 = 43

    /**
     * code verifier的最大允许长度。
     *
     * @see "Proof Key for Code Exchange by OAuth Public Clients (RFC 7636), Section 4.1
     */
    public static let MAX_CODE_VERIFIER_LENGTH: Int64 = 128

    /**
     * code verifier使用的默认熵值（以字节为单位）。
     */
    public static let DEFAULT_CODE_VERIFIER_ENTROPY: Int64 = 64

    /**
     * 与 generateRandomCodeVerifier(SecureRandom,Int64)一起使用时的最小允许熵值（以字节为单位）。
     */
    public static let MIN_CODE_VERIFIER_ENTROPY: Int64 = 32

    /**
     * 与 generateRandomCodeVerifier(SecureRandom,Int64)一起使用时的最大允许熵值（以字节为单位）。
     */
    public static let MAX_CODE_VERIFIER_ENTROPY: Int64 = 96

    /**
     * 合法的code verifier字符串的正则表达式，如规范中定义。
     *
     * @see "Proof Key for Code Exchange by OAuth Public Clients (RFC 7636), Section 4.1
     */
    private static let REGEX_CODE_VERIFIER: Regex = Regex("^[0-9a-zA-Z\\-\\.\\_\\~]{43,128}$", RegexOption())

    /**
     * 如果提供的code verifier无效，则抛出IllegalArgumentException异常。
     *
     * @param codeVerifier 待验证的code verifier字符串
     * @throws IllegalArgumentException 如果code verifier无效则抛出此异常
     * @see "Proof Key for Code Exchange by OAuth Public Clients (RFC 7636), Section 4.1
     */
    public static func checkCodeVerifier(codeVerifier: String): Unit {
        if (codeVerifier.size < MIN_CODE_VERIFIER_LENGTH) {
        	throw IllegalArgumentException("codeVerifier length is shorter than allowed by the PKCE specification")
        }

        if (codeVerifier.size > MAX_CODE_VERIFIER_LENGTH) {
            throw IllegalArgumentException("codeVerifier length is longer than allowed by the PKCE specification")
        }

        if (!REGEX_CODE_VERIFIER.matches(codeVerifier)) {
            throw IllegalArgumentException("codeVerifier string contains illegal characters")
        }
    }

    /**
     * 使用 SecureRandom 作为源生成随机的code verifier字符串，使用最小长度，
     * 默认值 DEFAULT_CODE_VERIFIER_ENTROPY
     *
     * @return 随机生成的code verifier字符串
     */
    public static func generateRandomCodeVerifier(): String {
        return generateRandomCodeVerifier(SecureRandom(priv: true), DEFAULT_CODE_VERIFIER_ENTROPY)
    }

    /**
     * 使用提供的源和指定的字节数生成随机的code verifier字符串。
     *
     * @param entropySource 随机数
     * @param entropyBytes 字节数
     * @return 随机生成的code verifier字符串
     * @throws IllegalArgumentException 当字节数小于最小允许值或大于最大允许值时抛出异常
     */
    public static func generateRandomCodeVerifier(entropySource: SecureRandom, entropyBytes: Int64): String {
        if (entropyBytes < MIN_CODE_VERIFIER_ENTROPY) {
        	throw IllegalArgumentException("entropyBytes is less than the minimum permitted")
        }
        if (entropyBytes > MAX_CODE_VERIFIER_ENTROPY) {
        	throw IllegalArgumentException("entropyBytes is greater than the maximum permitted")
        }
        var randomBytes: Array<UInt8> = Array<UInt8>(entropyBytes, repeat: 0)
        entropySource.nextBytes(randomBytes)
        return Base64Utils.encodeUrlWithoutPadding(randomBytes)
    }

    /**
     * 使用code verifier生成challenge，如果系统支持则使用SHA-256作为challenge方法
     * （所有Android设备都应该支持SHA-256），如果不支持则回退到
     *
     * @param codeVerifier code verifier字符串
     * @return 生成的challenge字符串
     * @throws NoneValueException 字符集不包含iso-8859-1
     */
    public static func deriveCodeVerifierChallenge(codeVerifier: String): String {
        var charset = match(Charsets.forName("iso-8859-1")){
            case Some(v) => v
            case None =>
                throw NoneValueException("ISO-8859-1 encoding not supported")
        }
        try {
            var encoder = charset.newEncoder()
            let sha256Instance: SHA256 = SHA256()
            let digestBytes: Array<Byte> = digest(sha256Instance, encoder.encode(codeVerifier))
            return Base64Utils.encodeUrlWithoutPadding(digestBytes)
        } catch (e: Exception) {
            Hilog.warn(10, "CodeVerifierUtil", "SHA-256 is not supported on this device! Using plain challenge")
            return codeVerifier
        }
    }

    /**
     * 返回在此系统上使用的challenge方法：通常是系统支持的 SHA-256
     * 否则使用 plain
     * 
     * @return challenge方法名
     */
    public static func getCodeVerifierChallengeMethod(): String {
        try {
            let sha256Instance: SHA256 = SHA256()
            return AuthorizationRequest.CODE_CHALLENGE_METHOD_S256
        } catch (e: Exception) {
            return AuthorizationRequest.CODE_CHALLENGE_METHOD_PLAIN
        }
    }
}