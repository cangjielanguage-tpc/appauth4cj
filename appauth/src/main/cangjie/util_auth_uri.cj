package appauth

import std.collection.ArrayList
import std.collection.TreeSet
import std.convert.*
import ohos.base.AppLog
import charset4cj.charset.unicode.UTF8Charset
import charset4cj.charset.encoding.Decoder
import std.io.ByteBuffer
import ohos.hilog.Hilog

public abstract class AuthUri <: ToString {
    public static let NOT_FOUND: Int64 = -1
    public static let NOT_CALCULATED: Int64 = -2

    public static let NOT_HIERARCHICAL: String = "This isn't a hierarchical URI."
    public static let DEFAULT_ENCODING: String = "UTF-8"
    public static let NOT_CACHED: String = "NOT CACHED"

    private static let HEX_DIGITS = "0123456789ABCDEF".toRuneArray()
    private static let INVALID_INPUT_CHARACTER = '\u{fffd}'

    private var userInfo: ?Part = None
    private var host: String = NOT_CACHED
    private var port: Int64 = NOT_CALCULATED

    /**
     * 获取解码后的用户信息
     * 
     * @return 解码后的用户信息字符串
     */
    public func getUserInfo(): String {
        return getUserInfoPart().getDecoded()
    }

    /**
     * 获取编码后的用户信息
     * 
     * @return 编码后的用户信息字符串
     */
    public func getEncodedUserInfo(): String {
        return getUserInfoPart().getEncoded()
    }

    /**
     * 获取主机名
     * 
     * @return 主机名字符串
     */
    public func getHost(): String {
        if (host == NOT_CACHED) {
        	host = parseHost()
        }
        return host
    }

    /**
     * 获取端口号
     * 
     * @return 端口号，如果未指定则返回默认值
     */
    public func getPort(): Int64 {
        if (port == NOT_CALCULATED) {
        	port = parsePort()
        }
        return port
    }

    /**
     * 获取查询参数名称集合
     * 
     * @return 包含所有查询参数名称的TreeSet集合
     * @throws IllegalArgumentException 如果URI是不透明的
     */
    public func getQueryParameterNames(): TreeSet<String> {
        var query = getEncodedQuery()
        if (query.isEmpty()) {
        	return TreeSet<String>()
        }

        var names = TreeSet<String>()
        var start = 0
        var queryCharBuffer = query.toRuneArray()

        do {
            var next = -1
        	var nextOption = queryCharBuffer.indexOf(r'&', start)
            if (let Some(index) <- nextOption) {
            	next = index
            }
            var end = if (next != -1) {
            	next
            } else {
                query.size
            }
            var separator = queryCharBuffer.indexOf(r'=', start).getOrThrow()
            if (separator > end || separator == -1) {
            	separator = end
            }

            var name = query[start..separator]
            names.add(decode(name))

            start = end + 1
        } while (start < query.size)

        return names
    }

    /**
     * 根据键获取查询参数值列表
     * 
     * @param key 查询参数的键
     * @return 包含指定键的所有值的ArrayList列表
     * @throws IllegalArgumentException 如果URI是不透明的
     * @throws NoneValueException 如果键为空
     */
    public func getQueryParameters(key: String): ArrayList<String> {
        if (key.isEmpty()) {
        	throw NoneValueException("key")
        }

        var query = getEncodedQuery()
        if (query.isEmpty()) {
        	return ArrayList<String>()
        }

        var encodedKey = URLEncoder.encode(key)
        var values = ArrayList<String>()
        var start = 0
        var queryCharBuffer = query.toRuneArray()
        do {
            var nextAmpersand = -1
        	var nextOption = queryCharBuffer.indexOf(r'&', start)
            if (let Some(next) <- nextOption) {
            	nextAmpersand = next
            }
            var end = if (nextAmpersand != -1) {
            	nextAmpersand
            } else {
                query.size
            }

            var separator = queryCharBuffer.indexOf(r'=', start).getOrThrow()
            if (separator > end || separator == -1) {
            	separator = end
            }
            var queryEquals = regionMatches(query, start, encodedKey, 0, encodedKey.size)
            if (separator - start == encodedKey.size && queryEquals) {
            	if (separator == end) {
            		values.add("")
            	} else {
                    var encodedValue = query[(separator + 1)..end]
                    values.add(decode(encodedValue))
            	}
            }

            if (nextAmpersand != -1) {
                start = nextAmpersand + 1
            } else {
                break
            }
        } while (true)

        return values
    }

    /**
     * 根据键获取查询参数值
     * 
     * @param key 查询参数的键
     * @return 指定键对应的值，如果不存在则返回空字符串
     * @throws IllegalArgumentException 如果URI是不透明的
     * @throws NoneValueException 如果键为空
     */
    public func getQueryParameter(key: String): String {
        if (key.isEmpty()) {
        	throw NoneValueException("key")
        }

        var query = getEncodedQuery()
        if (query.isEmpty()) {
        	return ""
        }

        var encodedKey = encode(key)
        var start = 0
        var queryCharBuffer = query.toRuneArray()
        do {
        	var nextAmpersand = -1
        	var nextOption = queryCharBuffer.indexOf(r'&', start)
            if (let Some(next) <- nextOption) {
            	nextAmpersand = next
            }
            var end = if (nextAmpersand != -1) {
            	nextAmpersand
            } else {
                query.size
            }

            var separator = queryCharBuffer.indexOf(r'=', start).getOrThrow()
            if (separator > end || separator == -1) {
            	separator = end
            }
            var queryEquals = regionMatches(query, start, encodedKey, 0, encodedKey.size)
            if (separator - start == encodedKey.size && queryEquals) {
            	if (separator == end) {
            		return ""
            	} else {
                    var encodedValue = query[(separator + 1)..end]
                    return decode(encodedValue, true, false)
            	}
            }

            if (nextAmpersand != -1) {
                start = nextAmpersand + 1
            } else {
                break
            }
        } while (true)
        return ""
    }

    /**
     * 解析URI字符串
     * 
     * @param uriString 需要解析的URI字符串
     * @return 解析后的AuthUri实例
     */
    public static func parse(uriString: String): AuthUri {
        return StringUri(uriString)
    }

    /**
     * 对字符串进行URL编码
     * 
     * @param s 需要编码的字符串
     * @return 编码后的字符串
     */
    public static func encode(s: String): String {
        return encode(s, "")
    }

    /**
     * 对字符串进行URL编码，允许指定不需要编码的字符
     * 
     * @param s 需要编码的字符串
     * @param allow 不需要编码的字符集合
     * @return 编码后的字符串
     */
    public static func encode(s: String, allow: String): String {
    	if (s.isEmpty()) {
    		return ""
    	}

        var encoded = StringBuilder()
        var oldLength = s.size
        var oldCharBuffer = s.toRuneArray()
        var current = 0
        while (current < oldLength) {
            var nextToEncode = current
            while (nextToEncode < oldLength && isAllowed(oldCharBuffer.get(nextToEncode), allow)) {
                nextToEncode ++
            }
            
            if (nextToEncode == oldLength) {
            	if (current == 0) {
            		return s
            	} else {
                    encoded.append(s[current..oldLength])
                    return encoded.toString()
            	}
            }

            if (nextToEncode > current) {
                encoded.append(s[current..nextToEncode])
            }

            current = nextToEncode
            var nextAllowed = current + 1
            while (nextAllowed < oldLength && !isAllowed(oldCharBuffer.get(nextAllowed), allow)) {
                nextAllowed ++
            }

            var toEncode = s[current..nextAllowed]

            var bytes: Array<UInt8> = toEncode.toArray()
            var bytesLength = bytes.size
            for (i in 0..bytesLength) {
            	encoded.append("%")
                encoded.append(HEX_DIGITS[Int64((bytes[i] & 0xf0) >> 4)])
                encoded.append(HEX_DIGITS[Int64(bytes[i] & 0xf)])
            }
            current = nextAllowed
        }
        return encoded.toString()
    }

    /**
     * 对URL编码的字符串进行解码
     * 
     * @param s 需要解码的字符串
     * @return 解码后的字符串
     */
    public static func decode(s: String): String {
        return decode(s, false, false)
    }

    /**
     * 对URL编码的字符串进行解码
     * 
     * @param s 需要解码的字符串
     * @param convertPlus 是否将加号转换为空格
     * @param throwOnFailure 解码失败时是否抛出异常
     * @return 解码后的字符串
     */
    public static func decode(s: String, convertPlus: Bool, throwOnFailure: Bool): String {
        var builder: StringBuilder = StringBuilder()
        var decoder = UTF8Charset.instance.newDecoder()
        var charBuffer: Array<Rune> = s.toRuneArray()
        var byteBuffer: ByteBuffer = ByteBuffer(s.size)
        var i = 0
        while (i < s.size) {
        	var c = charBuffer.get(i).getOrThrow()
            i++
            match (c) {
            	case r'+' =>
                    builder.append(decoder.decode(byteBuffer.bytes()))
                    if (convertPlus) {
                        builder.append(r' ')
                    } else {
                        builder.append(r'+')
                    }
                case r'%' =>
                    var hexValue: UInt8 = 0
                    for (j in 0..2) {
                    	try {
                            c = getNextCharacter(charBuffer, i, s.size)
                    	} catch (e: Exception) {
                    		if (throwOnFailure) {
                                throw IllegalArgumentException(e.message)
                    		} else {
                                builder.append(decoder.decode(byteBuffer.bytes()))
                                builder.append(INVALID_INPUT_CHARACTER)
                                return builder.toString()
                    		}
                    	}

                        i++

                        var newDigit = hexCharToValue(c)
                        if (newDigit < 0) {
                            if (throwOnFailure) {
                                throw IllegalArgumentException("Unexpected character: ${c}")
                    		} else {
                                builder.append(decoder.decode(byteBuffer.bytes()))
                                builder.append(INVALID_INPUT_CHARACTER)
                                break
                    		}
                        }
                        hexValue = UInt8(Int64(hexValue) * 0x10 + newDigit)
                    }
                    byteBuffer.writeByte(hexValue)
                case _ =>
                    builder.append(decoder.decode(byteBuffer.bytes()))
                    byteBuffer.clear()
                    builder.append(c)
            }
        }

        return builder.toString()
    }

    private func regionMatches(stringA: String, aoffset: Int64, stringB: String, boffset: Int64, len: Int64): Bool {
        if ((boffset < 0) || (aoffset < 0) || (aoffset > stringA.size - len) || (boffset > stringB.size - len)) {
            return false
        }

        var tmpA = stringA[aoffset..(aoffset + len)]
        var tmpB = stringB[boffset..(boffset + len)]
        
        if (tmpA != tmpB) {
        	return false
        }
        return true
    }

    private static func getNextCharacter(charBuffer: Array<Rune>, index: Int64, end: Int64): Rune {
        if (index >= end) {
        	throw IllegalArgumentException("Unexpected end of string")
        }
        return charBuffer.get(index).getOrThrow()
    }

    private static func hexCharToValue(c: Rune): Int64 {
        var cUInt32 = UInt32(c) // 转换成对应数值，比如 ‘A’ 转成 65
        if (r'0' <= c && c <= r'9') {
            return Int64(cUInt32 - UInt32(r'0'))
        }
        if (r'a' <= c && c <= r'f') {
            return Int64(cUInt32 - UInt32(r'a')) + 10
        }
        if (r'A' <= c && c <= r'F') {
            return Int64(cUInt32 - UInt32(r'A')) + 10
        }
        return -1
    }

    private static func isAllowed(ch: ?Rune, allow: String): Bool {
        var c: Rune = r' '
        if (ch.isNone()) {
        	return false
        } else {
            c = ch.getOrThrow()
        }
        if ((c >= r'A' && c <= r'Z') || (c >= r'a' && c <= r'z') || (c >= r'0' && c <= r'9')) {
        	return true
        }

        var tmpCharBuff = "_-!.~'()*".toRuneArray()
        if (tmpCharBuff.contains(c)) {
        	return true
        }

        var allowCharBuff = allow.toRuneArray()
        if (!allow.isEmpty() && allowCharBuff.contains(c)) {
        	return true
        }
        return false
    }

    private func getUserInfoPart(): Part {
        if (userInfo.isNone()) {
        	userInfo = Part.fromEncoded(parseUserInfo())
        }
        return userInfo.getOrThrow()
    }

    private func parseUserInfo(): String {
        var authority = getEncodedAuthority()
        if (authority.isEmpty()) {
        	return ""
        }
        var endOption = authority.lastIndexOf('@')
        if (let Some(end) <- endOption) {
        	return authority[0..end]
        } else {
            return ""
        }
    }
    
    private func parseHost(): String {
    	var authority = getEncodedAuthority()
        if (authority.isEmpty()) {
        	return ""
        }

        var userInfoSeparator = authority.lastIndexOf('@') ?? -1
        var portSeparator = findPortSeparator(authority)
        var encodedHost = if(portSeparator == NOT_FOUND) {
            authority[(userInfoSeparator + 1)..]
        } else {
            authority[(userInfoSeparator + 1)..portSeparator]
        }

        return decode(encodedHost)
    }

    private func parsePort(): Int64 {
        var authority = getEncodedAuthority()
        var portSeparator = findPortSeparator(authority)
        if (portSeparator == NOT_FOUND) {
                return -1
        }
        var portString = decode(authority[(portSeparator + 1)..])
        try {
        	return Int64.parse(portString)
        } catch (e: Exception) {
            AppLog.warn("Error parsing port string. ${e.message}")
        	return -1
        }
    }

    private func findPortSeparator(authority: String): Int64 {
        if (authority.isEmpty()) {
        	return NOT_FOUND
        }
        var charBuffer = authority.toRuneArray()
        for (i in (charBuffer.size - 1)..0 : -1) {
        	var character = charBuffer.get(i).getOrThrow()
            if (character == r':') {
            	return i
            }
            if (character < r'0' || character > r'9') {
            	return NOT_FOUND
            }
        }
        return NOT_FOUND
    }

    // ------- abstract func
    /**
     * 获取URI的方案部分
     * 
     * @return URI的方案字符串
     */
    public func getScheme(): String
    
    /**
     * 获取URI的方案特定部分（解码后）
     * 
     * @return 解码后的方案特定部分字符串
     */
    public func getSchemeSpecificPart(): String
    
    /**
     * 获取URI的方案特定部分（编码后）
     * 
     * @return 编码后的方案特定部分字符串
     */
    public func getEncodedSchemeSpecificPart(): String
    
    /**
     * 获取URI的权限部分（解码后）
     * 
     * @return 解码后的权限部分字符串
     */
    public func getAuthority(): String
    
    /**
     * 获取URI的权限部分（编码后）
     * 
     * @return 编码后的权限部分字符串
     */
    public func getEncodedAuthority(): String
    
    /**
     * 获取URI的路径部分（解码后）
     * 
     * @return 解码后的路径部分字符串
     */
    public func getPath(): String
    
    /**
     * 获取URI的路径部分（编码后）
     * 
     * @return 编码后的路径部分字符串
     */
    public func getEncodedPath(): String
    
    /**
     * 获取URI的查询部分（解码后）
     * 
     * @return 解码后的查询部分字符串
     */
    public func getQuery(): String
    
    /**
     * 获取URI的查询部分（编码后）
     * 
     * @return 编码后的查询部分字符串
     */
    public func getEncodedQuery(): String
    
    /**
     * 获取URI的片段部分（解码后）
     * 
     * @return 解码后的片段部分字符串
     */
    public func getFragment(): String
    
    /**
     * 获取URI的片段部分（编码后）
     * 
     * @return 编码后的片段部分字符串
     */
    public func getEncodedFragment(): String
    
    /**
     * 将URI转换为字符串表示
     * 
     * @return URI的字符串表示
     */
    public func toString(): String
    
    /**
     * 创建URI构建器
     * 
     * @return Uri_Builder实例
     */
    public func buildUpon(): Uri_Builder
}

public class Uri_Builder {
	private var scheme: String = ""
    private var authority: ?Part = None
    private var path: ?PathPart = None
    private var query: ?Part = None
    private var fragment: ?Part = None

    /**
     * 构造一个新的Uri_Builder实例
     */
    public Uri_Builder() {}

    /**
     * 设置URI的scheme部分
     * 
     * @param scheme URI的scheme
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func setScheme(scheme: String): Uri_Builder {
        this.scheme = scheme
    	return this
    }

    /**
     * 设置URI的authority部分（解码后的值）
     * 
     * @param authority URI的authority部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func decodedAuthority(authority: String): Uri_Builder {
        return setAuthority(Part.fromDecoded(authority))
    }

    /**
     * 设置URI的authority部分（编码后的值）
     * 
     * @param authority URI的authority部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func encodedAuthority(authority: String): Uri_Builder {
        return setAuthority(Part.fromEncoded(authority))
    }

    /**
     * 设置URI的path部分（解码后的值）
     * 
     * @param path URI的path部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func decodedPath(path: String): Uri_Builder {
        return setPath(PathPart.fromDecoded(path))
    }

    /**
     * 设置URI的path部分（编码后的值）
     * 
     * @param path URI的path部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func encodedPath(path: String): Uri_Builder {
        return setPath(PathPart.fromEncoded(path))
    }

    /**
     * 向URI的path部分追加一个解码后的路径段
     * 
     * @param newSegment 要追加的路径段
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func appendDecodedPath(newSegment: String): Uri_Builder {
        return setPath(PathPart.appendDecodedSegment(path, newSegment))
    }

    /**
     * 向URI的path部分追加一个编码后的路径段
     * 
     * @param newSegment 要追加的路径段
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func appendEncodedPath(newSegment: String): Uri_Builder {
        return setPath(PathPart.appendEncodedSegment(path, newSegment))
    }

    /**
     * 设置URI的query部分（解码后的值）
     * 
     * @param query URI的query部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func decodedQuery(query: String): Uri_Builder {
        return setQuery(Part.fromDecoded(query))
    }

    /**
     * 设置URI的query部分（编码后的值）
     * 
     * @param query URI的query部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func encodedQuery(query: String): Uri_Builder {
        return setQuery(Part.fromEncoded(query))
    }

    /**
     * 设置URI的fragment部分（解码后的值）
     * 
     * @param fragment URI的fragment部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func decodedFragment(fragment: String): Uri_Builder {
        return setFragment(Part.fromDecoded(fragment))
    }

    /**
     * 设置URI的fragment部分（编码后的值）
     * 
     * @param fragment URI的fragment部分
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func encodedFragment(fragment: String): Uri_Builder {
        return setFragment(Part.fromEncoded(fragment))
    }

    /**
     * 向URI的query部分追加一个参数
     * 
     * @param key 参数名
     * @param value 参数值
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func appendQueryParameter(key: String, value: String): Uri_Builder {
        var encodedParameter = "${AuthUri.encode(key)}=${AuthUri.encode(value)}"
        if (query.isNone()) {
        	query = Part.fromEncoded(encodedParameter)
            return this
        }

        var oldQuery = query.getOrThrow().getEncoded()
        if (oldQuery.isEmpty()) {
            query = Part.fromEncoded(encodedParameter)
        } else {
            query = Part.fromEncoded("${oldQuery}&${encodedParameter}")
        }
        return this
    }

    /**
     * 清除URI的query部分
     * 
     * @return 当前Uri_Builder实例，用于链式调用
     */
    public func clearQuery(): Uri_Builder {
        this.query = None
        return this
    }

    /**
     * 根据当前设置构建AuthUri实例
     * 
     * @return 构建的AuthUri实例
     * @throws NoneValueException 如果是不透明URI但没有设置scheme
     */
    public func build(): AuthUri {
        var authority_param = if (authority.isNone()) {
            	Part.EMPTY
            } else {
                authority.getOrThrow()
            }

            var query_param = if (query.isNone()) {
            	Part.EMPTY
            } else {
                query.getOrThrow()
            }

            var fragment_param = if (fragment.isNone()) {
            	Part.EMPTY
            } else {
                fragment.getOrThrow()
            }

            var path_param = if (let Some(p) <- path) {
            	if (hasSchemeOrAuthority()) {
                    path = PathPart.makeAbsolute(p)
            	}
                path.getOrThrow()
            } else {
                PathPart.EMPTY
            }
            return HierarchicalUri(scheme, authority_param, path_param, query_param, fragment_param)
    }

    private func hasSchemeOrAuthority(): Bool {
        if (!scheme.isEmpty()) {
        	return true
        } else {
            if (authority.isSome()) {
            	return true
            } else {
                return false
            }
        }
    }

    func setAuthority(authority: Part): Uri_Builder {
        this.authority = authority
        return this
    }

    func setPath(path: PathPart): Uri_Builder {
        this.path = path
        return this
    }

    func setQuery(query: Part): Uri_Builder {
        this.query = query
        return this
    }

    func setFragment(fragment: Part): Uri_Builder {
        this.fragment = fragment
        return this
    }
}
