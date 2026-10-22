package appauth

import std.collection.HashMap

class Part {
    static let REPRESENTATION_ENCODED: Int64 = 1
    static let REPRESENTATION_DECODED: Int64 = 2

    static let EMPTY: Part = Part("", "")

    var encodedString: String
    var decodedString: String
    private let mCanonicalRepresentation: Int64

    private static let INVALID_INPUT_CHARACTER: Rune = r'\u{fffd}'

    private static let RUNE_TO_INT: HashMap<Rune, Int64> = HashMap<Rune, Int64>()

    private Part(encoded: String, decoded: String) {
        if (encoded != AuthUri.NOT_CACHED) {
            mCanonicalRepresentation = REPRESENTATION_ENCODED
            encodedString = encoded
            decodedString = AuthUri.NOT_CACHED
        } else if (decoded != AuthUri.NOT_CACHED) {
            mCanonicalRepresentation = REPRESENTATION_DECODED
            encodedString = AuthUri.NOT_CACHED
            decodedString = decoded
        } else {
            throw IllegalArgumentException("Neither encoded nor decoded")
        }
    }

    public func getEncoded(): String {
        if (encodedString != AuthUri.NOT_CACHED) {
        	return encodedString
        } else {
            encodedString = AuthUri.encode(decodedString)
            return encodedString
        }
    }

    public func getDecoded(): String {
        if (decodedString != AuthUri.NOT_CACHED) {
        	return decodedString
        } else {
            decodedString = AuthUri.decode(encodedString)
            return decodedString
        }
    }

    public func isEmpty(): Bool {
        if ((encodedString == "" || encodedString == AuthUri.NOT_CACHED) && (decodedString == "" || decodedString == AuthUri.NOT_CACHED)) {
    		return true
    	}
        return false
    }

    static func from(encoded: String, decoded: String): Part {
        return Part(encoded, decoded)
    }

    static func fromEncoded(encoded: String): Part {
        return from(encoded, AuthUri.NOT_CACHED)
    }

    static func fromDecoded(decoded: String): Part {
        return from(AuthUri.NOT_CACHED, decoded)
    }
}

class PathPart {
    static let REPRESENTATION_ENCODED: Int64 = 1
    static let REPRESENTATION_DECODED: Int64 = 2

    static let EMPTY: PathPart = PathPart("", "")

    var encodedString: String
    var decodedString: String
    private let mCanonicalRepresentation: Int64

    private PathPart(encoded: String, decoded: String) {
        if (encoded != AuthUri.NOT_CACHED) {
            mCanonicalRepresentation = REPRESENTATION_ENCODED
            encodedString = encoded
            decodedString = AuthUri.NOT_CACHED
        } else if (decoded != AuthUri.NOT_CACHED) {
            mCanonicalRepresentation = REPRESENTATION_DECODED
            encodedString = AuthUri.NOT_CACHED
            decodedString = decoded
        } else {
            throw IllegalArgumentException("Neither encoded nor decoded")
        }
    }

    public func getEncoded(): String {
        if (encodedString != AuthUri.NOT_CACHED) {
        	return encodedString
        } else {
            encodedString = AuthUri.encode(decodedString, "/")
            return encodedString
        }
    }

    public func getDecoded(): String {
        if (decodedString != AuthUri.NOT_CACHED) {
        	return decodedString
        } else {
            decodedString = AuthUri.decode(encodedString)
            return decodedString
        }
    }

    public func isEmpty(): Bool {
    	if ((encodedString == "" || encodedString == AuthUri.NOT_CACHED) && (decodedString == "" || decodedString == AuthUri.NOT_CACHED)) {
    		return true
    	}
        return false
    }

    static func appendEncodedSegment(oldPathPart: ?PathPart, newSegment: String): PathPart {
        if (let Some(oldPart) <- oldPathPart) {
        	var oldPath: String = oldPart.getDecoded()
            var newPath: String = ""
            let oldCharBuffer: Array<Rune> = oldPath.toRuneArray()
            if (oldPath.isEmpty()) {
                newPath = "/${newSegment}"
            } else if (oldCharBuffer.last.getOrThrow() == r'/') {
                newPath = "${oldPath}${newSegment}"
            } else {
                newPath = "${oldPath}/${newSegment}"
            }
            return fromEncoded(newPath)
        } else {
            return fromEncoded("/${newSegment}")
        }
    }

    static func makeAbsolute(oldPart: PathPart): PathPart {
        var encodedCached: Bool = oldPart.encodedString != AuthUri.NOT_CACHED
    	var oldPath: String = if (encodedCached) {
    		oldPart.encodedString
    	} else {
            oldPart.decodedString
    	}

        if (oldPath.isEmpty() || oldPath.startsWith("/")) {
        	return oldPart
        }

        var newEncoded: String = if (encodedCached) {
    		"/${oldPart.encodedString}"
    	} else {
            AuthUri.NOT_CACHED
    	}

        var decodedCached: Bool = oldPart.decodedString != AuthUri.NOT_CACHED

        var newDecoded: String = if (decodedCached) {
    		"/${oldPart.decodedString}"
    	} else {
            AuthUri.NOT_CACHED
    	}

        return PathPart(newEncoded, newDecoded)
    }

    static func appendDecodedSegment(oldPart: ?PathPart, decoded: String): PathPart {
        return appendEncodedSegment(oldPart, AuthUri.encode(decoded))
    }

    static func from(encoded: String, decoded: String): PathPart {
        return PathPart(encoded, decoded)
    }

    static func fromEncoded(encoded: String): PathPart {
        return from(encoded, AuthUri.NOT_CACHED)
    }

    static func fromDecoded(decoded: String): PathPart {
        return from(AuthUri.NOT_CACHED, decoded)
    }
}