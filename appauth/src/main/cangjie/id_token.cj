package appauth

import std.collection.HashSet
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonObject
import stdx.encoding.base64.fromBase64String
import stdx.encoding.json.JsonValue
import std.regex.Regex
import stdx.encoding.json.JsonException
import std.collection.ArrayList
import ohos.system_date_time.SystemDateTime
import std.math.abs

public class IdToken {
    private static let KEY_ISSUER: String = "iss"
    private static let KEY_SUBJECT: String = "sub"
    private static let KEY_AUDIENCE: String = "aud"
    private static let KEY_EXPIRATION: String = "exp"
    private static let KEY_ISSUED_AT: String = "iat"
    private static let KEY_NONCE: String = "nonce"
    private static let KEY_AUTHORIZED_PARTY: String = "azp"
    private static let MILLIS_PER_SECOND: Int64 = 1000
    private static let TEN_MINUTES_IN_SECONDS: Int64 = 600

    private static let PARAMS_ARRAY: Array<String> = [
            KEY_ISSUER,
            KEY_SUBJECT,
            KEY_AUDIENCE,
            KEY_EXPIRATION,
            KEY_ISSUED_AT,
            KEY_NONCE,
            KEY_AUTHORIZED_PARTY
        ]
    static let BUILT_IN_CLAIMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)

    public let issuer: String
    public let subject: String
    public let audience: Array<String>
    public let expiration: Int64
    public let issuedAt: Int64
    public let nonce: String
    public let authorizedParty: String
    public let additionalClaims: Map<String, String>

    init(
        issuer: String,
        subject: String,
        audience: Array<String>,
        expiration: Int64,
        issuedAt: Int64
    ) {
        this(issuer, subject, audience, expiration, issuedAt, "", "", HashMap<String, String>())
    }

    init(
        issuer: String,
        subject: String,
        audience: Array<String>,
        expiration: Int64,
        issuedAt: Int64,
        nonce: String,
        authorizedParty: String
    ) {
        this(issuer, subject, audience, expiration, issuedAt, nonce, authorizedParty, HashMap<String, String>())
    }

    init(
        issuer: String,
        subject: String,
        audience: Array<String>,
        expiration: Int64,
        issuedAt: Int64,
        nonce: String,
        authorizedParty: String,
        additionalClaims: Map<String, String>
    ) {
        this.issuer = issuer
        this.subject = subject
        this.audience = audience
        this.expiration = expiration
        this.issuedAt = issuedAt
        this.nonce = nonce
        this.authorizedParty = authorizedParty
        this.additionalClaims = additionalClaims
    }

    private static func parseJwtSection(section: String): JsonObject {
        var startSize = section.size
        var builder: StringBuilder = StringBuilder(section)
        var remainder: Int64 = section.size % 4
        if (remainder != 0) {
        	for (i in 0..(4-remainder)) {
                builder.append("=")
            }
        }
        var decodedSection: Array<Byte> = fromBase64String(builder.toString()).getOrThrow()
        var jsonString: String = String.fromUtf8(decodedSection)
        return JsonValue.fromStr(jsonString).asObject()
    }

    static func from(token: String): IdToken {
        let r = Regex("\\.")
        var sections: Array<String> = r.split(token)
        if (sections.size <= 1) {
        	throw IllegalArgumentException("ID token must have both header and claims section")
        }
        parseJwtSection(sections[0])
        var claims: JsonObject = parseJwtSection(sections[1])

        let issuer: String = JsonUtil.getString(claims, KEY_ISSUER)
        let subject: String = JsonUtil.getString(claims, KEY_SUBJECT)
        var audience: ArrayList<String> = ArrayList<String>()
        try {
        	audience = JsonUtil.getStringList(claims, KEY_AUDIENCE)
        } catch (e: JsonException) {
        	audience.add(JsonUtil.getString(claims, KEY_AUDIENCE))
        }
        let expiration: Int64 = claims.get(KEY_EXPIRATION).getOrThrow().asInt().getValue()
        let issuedAt: Int64 = claims.get(KEY_ISSUED_AT).getOrThrow().asInt().getValue()
        let nonce: String = JsonUtil.getStringIfDefined(claims, KEY_NONCE)
        let authorizedParty: String = JsonUtil.getStringIfDefined(claims, KEY_AUTHORIZED_PARTY)
        
        var claimsMap = claims.getFields()
        for (key in BUILT_IN_CLAIMS) {
        	claimsMap.remove(key)
        }

        var additionalClaims = JsonUtil.toMap(JsonObject(claimsMap))

        return IdToken(
            issuer,
            subject,
            audience.toArray(),
            expiration,
            issuedAt,
            nonce,
            authorizedParty,
            additionalClaims
        )
    }
    
    func validate(tokenRequest: TokenRequest): Unit {
    	validate(tokenRequest, false)
    }
    
    func validate(tokenRequest: TokenRequest, skipIssuerHttpsCheck: Bool): Unit {
        var discoveryDoc: ?AuthorizationServiceDiscovery = tokenRequest.configuration.discoveryDoc
        if (let Some(doc) <- discoveryDoc) {
            var expectedIssuer: String = doc.getIssuer()
            if (issuer != expectedIssuer) {
                throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Issuer mismatch")
            }
            var issuerUri = AuthUri.parse(issuer)
            if (!skipIssuerHttpsCheck && issuerUri.getScheme() != "https") {
                throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Issuer must be an https URL")
            }

            if (issuerUri.getHost().isEmpty()) {
                throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Issuer host can not be empty")
            }

            if (!issuerUri.getFragment().isEmpty() || issuerUri.getQueryParameterNames().size > 0) {
                throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Issuer URL should not contain query parameters or fragment components")
            }
        }

        var clientId: String = tokenRequest.clientId
        if (!audience.contains(clientId) && clientId != authorizedParty) {
        	throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Audience mismatch")
        }

        var nowInSeconds = SystemDateTime.getTime() / MILLIS_PER_SECOND
        if (nowInSeconds > expiration) { // 时间戳
        	throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "ID Token expired")
        }
        
        if (abs(nowInSeconds - issuedAt) > TEN_MINUTES_IN_SECONDS) {
        	throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Issued at time is more than 10 minutes before or after the current time")
        }

        if (GrantTypeValues.AUTHORIZATION_CODE == tokenRequest.grantType) {
        	var expectedNonce: String = tokenRequest.nonce
            if (nonce != expectedNonce) {
            	throw AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_VALIDATION_ERROR,
                    "Nonce mismatch")
            }
        }
    }
}