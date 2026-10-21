package appauth

class HierarchicalUri <: AuthUri {
    private let scheme: String
    private let authority: Part
    private let path: PathPart
    private let query: Part
    private let fragment: Part

    var ssp: ?Part = None
    var uriString: String = AuthUri.NOT_CACHED

    HierarchicalUri(scheme: String, authority: Part, path: PathPart, query: Part, fragment: Part) {
        this.scheme = scheme
        this.authority = authority
        this.path = path
        this.query = query
        this.fragment = fragment
    }

    public func getScheme(): String {
        return scheme
    }

    public func getSchemeSpecificPart(): String {
        return getSsp().getDecoded()
    }

    public func getEncodedSchemeSpecificPart(): String {
        return getSsp().getEncoded()
    }

    public func getAuthority(): String {
        return authority.getDecoded()
    }

    public func getEncodedAuthority(): String {
        return authority.getEncoded()
    }

    public func getPath(): String {
        return path.getDecoded()
    }

    public func getEncodedPath(): String {
        return path.getEncoded()
    }

    public func getQuery(): String {
        return query.getDecoded()
    }

    public func getEncodedQuery(): String  {
        return  query.getEncoded()
    }

    public func getFragment(): String {
        return fragment.getDecoded()
    }

    public func getEncodedFragment(): String {
        return fragment.getEncoded()
    }

    public func toString(): String {
        if (uriString == AuthUri.NOT_CACHED) {
        	uriString = makeUriString()
        }
        return uriString
    }

    public func buildUpon(): Uri_Builder {
        return Uri_Builder().setScheme(scheme).setAuthority(authority).setPath(path).setQuery(query).setFragment(fragment)
    }

    private func makeUriString(): String {
    	var builder = StringBuilder()
        if (!scheme.isEmpty()) {
        	builder.append("${scheme}:")
        }
        builder.append(appendSspTo().toString())
        var fragmentTmp = fragment.getEncoded()
        if (!fragmentTmp.isEmpty()) {
        	builder.append("#${fragment.getEncoded()}")
        }
        return builder.toString()
    }

    private func getSsp(): Part {
        if (ssp.isNone() || ssp.getOrThrow().isEmpty()) {
        	ssp = Part.fromEncoded(makeSchemeSpecificPart())
        }
        return ssp.getOrThrow()
    }

    private func makeSchemeSpecificPart(): String {
        return appendSspTo().toString()
    }

    private func appendSspTo(): StringBuilder {
        var builder: StringBuilder = StringBuilder()
        var encodedAuthority =  authority.getEncoded()
        if (!encodedAuthority.isEmpty()) {
        	builder.append("//${encodedAuthority}")
        }

        var encodedPath = path.getEncoded()
        if (!encodedPath.isEmpty()) {
        	builder.append(encodedPath)
        }

        var encoded = query.getEncoded()
        if (!encoded.isEmpty()) {
            builder.append("?${encoded}")
        }

        return builder
    }
}