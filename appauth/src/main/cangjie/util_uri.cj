package appauth

import std.collection.ArrayList
import std.collection.HashMap
import std.convert.*
import std.collection.Map

public class UriUtil {
    /**
     * 解析URI字符串并返回AuthUri对象的可选值
     * 
     * @param uri 需要解析的URI字符串
     * @return 如果URI有效则返回包含AuthUri的Option对象，否则返回None
     */
    public static func parseUriIfAvailable(uri: String): Option<AuthUri> {
        if (uri.isEmpty()) {
        	return None
        }
        return AuthUri.parse(uri)
    }

    /**
     * 如果参数不为空，则向URI构建器添加查询参数
     * 
     * @param builder URI构建器实例
     * @param paramName 查询参数名称
     * @param value 查询参数值
     * @return 更新后的URI构建器实例
     */
    public static func appendQueryParameterIfNotNull(builder: Uri_Builder, paramName: String, value: String): Uri_Builder {
        if (paramName.isEmpty() || value.isEmpty()) {
        	return Uri_Builder()
        }
        builder.appendQueryParameter(paramName, value)
    }

    /**
     * 从AuthUri对象中获取指定名称的查询参数并解析为Int64类型
     * 
     * @param uri AuthUri对象
     * @param param 查询参数名称
     * @return 如果参数存在且能成功解析为Int64则返回包含该值的Option对象，否则返回None
     */
    public static func getInt64QueryParameter(uri: AuthUri, param: String): Option<Int64> {
        var valueStr = uri.getQueryParameter(param)
        if (valueStr.isEmpty()) {
        	return None
        } else {
            return Int64.parse(valueStr)
        }
    }

    /**
     * 对参数映射进行URL编码
     * 
     * @param parameters 包含键值对参数的Map对象
     * @return URL编码后的字符串
     */
    public static func formUrlEncode(parameters: Map<String, String>): String {
        if (parameters.size == 0) {
        	return ""
        }
        var builder = StringBuilder()

        var keys = parameters.keys()
        for (key in keys) {
            builder.append("${key}=${formUrlEncodeValue(parameters.get(key).getOrThrow())}")
            builder.append("&")
        }
        return builder.toString().trimEnd("&")
    }

    /**
     * 对单个值进行URL编码
     * 
     * @param value 需要编码的字符串值
     * @return URL编码后的字符串
     */
    public static func formUrlEncodeValue(value: String): String {
        return URLEncoder.encode(value)
    }
    
    /**
     * 对URL编码的字符串进行解码
     * 
     * @param encoded URL编码的字符串
     * @return 包含键值对的ArrayList对象
     */
    public static func formUrlDecode(encoded: String): ArrayList<Pair> {
    	if (encoded.isEmpty()) {
    		return ArrayList<Pair>()
    	}

        var parts = encoded.split("&")
        var params = ArrayList<Pair>()
        for (part in parts) {
        	var paramAndValue = part.split("=")
            var param = paramAndValue[0]
            var encodedValue = paramAndValue[1]
            var pairData = Pair(param, URLEncoder.decode(encodedValue))
            params.add(pairData)
        }

        return params
    }

    /**
     * 对URL编码的字符串进行解码并返回唯一键值映射
     * 
     * @param encoded URL编码的字符串
     * @return 包含唯一键值对的HashMap对象
     */
    public static func formUrlDecodeUnique(encoded: String): HashMap<String, String> {
        var params = formUrlDecode(encoded)
        var uniqueParams = HashMap<String, String>()
        for (param in params) {
        	var key = param.getKey()
            var value = param.getValue()
            uniqueParams.add(key, value)
        }

        return uniqueParams
    }
}