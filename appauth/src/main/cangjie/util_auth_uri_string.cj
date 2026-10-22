package appauth

class StringUri <: AuthUri {
    private let uriString: String

	private var scheme: String = NOT_CACHED
    private var authority: ?Part = None
    private var path: ?PathPart = None
    private var query: ?Part = None
    private var fragment: ?Part = None

    private var cachedSsi: Int64 = NOT_CALCULATED
    private var cachedFsi: Int64 = NOT_CALCULATED

    var ssp: ?Part = None

    StringUri(uriString: String) {
        if (uriString.isEmpty()) {
        	throw NoneValueException("uriString")
        }
        this.uriString = uriString
    }

    public func getScheme(): String {
        if (scheme != NOT_CACHED) {
            return scheme
        } else {
        	scheme = parseScheme()
            return scheme
        }
    }

    public func getSchemeSpecificPart(): String {
        return getSsp().getDecoded()
    }

    public func getEncodedSchemeSpecificPart(): String {
        return getSsp().getEncoded()
    }

    public func getEncodedAuthority(): String {
        getAuthorityPart().getEncoded()
    }

    public func getAuthority(): String {
        return getAuthorityPart().getDecoded()
    }

    public func getEncodedPath(): String {
        return getPathPart().getEncoded()
    }

    public func getPath(): String {
        return getPathPart().getDecoded()
    }

    public func getEncodedQuery(): String {
        return getQueryPart().getEncoded()
    }

    public func getQuery(): String {
        return getQueryPart().getDecoded()
    }

    public func getEncodedFragment(): String {
        return getFragmentPart().getEncoded()
    }

    public func getFragment(): String {
        return getFragmentPart().getDecoded()
    }

    public func toString(): String {
        return uriString
    }

    public func buildUpon(): Uri_Builder {
        return Uri_Builder().setScheme(getScheme())
            .setAuthority(getAuthorityPart())
            .setPath(getPathPart())
            .setQuery(getQueryPart())
            .setFragment(getFragmentPart())
    }

    private func findFragmentSeparator(): Int64 {
        if (cachedSsi == NOT_CALCULATED) {
            var tmp = uriString.indexOf('#', findSchemeSeparator())
            if (let Some(index) <- tmp) {
            	cachedSsi = index
            } else {
                cachedSsi = -1
            }
        }
        return cachedSsi
    }

    private func findSchemeSeparator(): Int64 {
        if (cachedFsi == NOT_CALCULATED) {
            var tmp = uriString.indexOf(':')
            if (let Some(index) <- tmp) {
            	cachedFsi = index
            } else {
                cachedFsi = -1
            }
        }
        return cachedFsi
    }

    private func parseScheme(): String {
        var ssi: Int64 = findSchemeSeparator()
        if (ssi == NOT_FOUND) {
        	return ""
        } else {
        	return uriString[0..ssi]
        }
    }

    private func parseQuery(): String {
    	var qsiOption = uriString.indexOf('?', findSchemeSeparator())
        if (qsiOption.isNone()) {
            return ""
        }

        var qsi = qsiOption.getOrThrow()
        var fsi = findFragmentSeparator()

        if (fsi == NOT_FOUND) {
            var beginIndex =
        	return uriString[(qsi + 1)..]
        }

        if (fsi < qsi) {
        	return ""
        }

        return uriString[(qsi + 1)..fsi]
    }

    private func getAuthorityPart(): Part {
        if (authority.isNone()) {
        	var encodedAuthority = parseAuthority(uriString, findSchemeSeparator())
            authority = Part.fromEncoded(encodedAuthority)
        }
        return authority.getOrThrow()
    }

    private func getPathPart(): PathPart {
        if (path.isNone()) {
        	path = PathPart.fromEncoded(parsePath(uriString, findSchemeSeparator()))
        }
        return path.getOrThrow()
    }

    private func parseAuthority(uriString: String, ssi: Int64): String {
        var length = uriString.size
        let charBuf: Array<Rune> = uriString.toRuneArray()
        if (length > ssi + 2 && charBuf[ssi + 1] == r'/' && charBuf[ssi + 2] == r'/') {
        	var end = ssi + 3
            while (end < length) {
            	match (charBuf[end]) {
            		case r'/' => break
                    case r'\\' => break
                    case r'?' => break
                    case r'#' => break
                    case _ =>
                        end++
                        continue
            	}
            }
            return uriString[(ssi + 3)..end]
        }
        return ""
    }

    private func parsePath(uriString: String, ssi: Int64): String {
        var length = uriString.size
        let charBuf: Array<Rune> = uriString.toRuneArray()
        var pathStart = -1
        if (length > ssi + 2 && charBuf[ssi + 1] == r'/' && charBuf[ssi + 2] == r'/') {
        	pathStart = ssi + 3
            while (pathStart < length) {
            	match (charBuf[pathStart]) {
            		case r'/' => break
                    case r'\\' => break
                    case r'?' => break
                    case r'#' => break
                    case _ =>
                        pathStart++
                        continue
            	}
            }
        } else {
            pathStart = ssi + 1
        }

        var pathEnd = pathStart
        while (pathEnd < length) {
            match (charBuf[pathEnd]) {
                case r'?' => break
                case r'#' => break
                case _ =>
                    pathEnd++
                    continue
            }
        }
        return uriString[pathStart..pathEnd]
    }

    private func getQueryPart(): Part {
        if (query.isNone()) {
        	query = Part.fromEncoded(parseQuery())
        }
        return query.getOrThrow()
    }

    private func getFragmentPart(): Part {
        if (fragment.isNone()) {
        	fragment = Part.fromEncoded(parseFragment())
        }
        return fragment.getOrThrow()
    }

    private func parseFragment(): String {
    	var fsi = findFragmentSeparator()
        if (fsi == NOT_FOUND) {
        	return ""
        } else {
            return uriString[(fsi + 1)..]
        }
    }

    private func getSsp(): Part {
        if (ssp.isNone()) {
        	ssp = Part.fromEncoded(parseSsp())
        }
        return ssp.getOrThrow()
    }

    private func parseSsp(): String {
    	var ssi = findSchemeSeparator()
        var fsi = findFragmentSeparator()
        if (fsi == AuthUri.NOT_FOUND) {
        	return uriString[(ssi + 1)..]
        } else {
            return uriString[(ssi + 1)..fsi]
        }
    }
}