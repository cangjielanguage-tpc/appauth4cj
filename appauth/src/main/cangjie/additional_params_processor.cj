package appauth

import std.collection.TreeSet
import std.collection.HashSet
import std.collection.ReadOnlySet
import std.collection.TreeMap
import std.collection.Map
import std.collection.Set
import stdx.encoding.json.JsonObject
import stdx.encoding.url.URL

import ohos.hilog.Hilog

class AdditionalParamsProcessor {
    static func builtInParams(params: Array<String>): HashSet<String> {
        var set: HashSet<String> = HashSet<String>(params)
        return set
    }

    static func checkAdditionalParams(params: Map<String, String>, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        var keys = params.keys()
        for (key in keys) {
            var value = params.get(key) ?? ""
            if (value.isEmpty()) {
                Hilog.warn(0, "appauth4cj", "[AdditionalParamsProcessor] additional parameter ${key} values is empty")
            	continue
            }
            if (builtInParams.contains(key)) {
            	throw IllegalArgumentException("Parameter ${key} is directly supported via the authorization request builder, use the builder method instead")
            }
            additionalParams.add(key, value)
        }
        return additionalParams
    }

    static func extractAdditionalParams(json: JsonObject, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        var valueMap = json.getFields()
        var keys = valueMap.keys()
        for (key in keys) {
            if (!builtInParams.contains(key)) {
            	var value = valueMap.get(key).getOrThrow().toString()
                additionalParams.add(key, value)
            }
        }
        return additionalParams
    }

    static func extractAdditionalParams(uri: AuthUri, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        for (param in uri.getQueryParameterNames()) {
        	if (!builtInParams.contains(param)) {
                additionalParams.add(param, uri.getQueryParameter(param))
            }
        }
        return additionalParams
    }
}