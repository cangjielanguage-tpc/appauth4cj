package appauth

import std.collection.TreeSet
import std.collection.Set
import std.collection.ArrayList

class AsciiStringListUtil {

    /**
     * 把参数中的字符串集合连接成一个字符串，用空格分开，重复数据只保留一条
     * 
     * @param strings 字符串集合
     * @return 用空格分隔的去重字符串
     * @throws NoneValueException 集合数据不能有空值
     * @throws IllegalArgumentException 当试图构造长度超过 UInt32 的最大值的字符串时抛出异常
     */
    public static func iterableToString(strings: Collection<String>): String {
        var stringList: ArrayList<String> = ArrayList<String>()
        for (str in strings) {
        	if (str.isEmpty()) {
        		throw NoneValueException("[AsciiStringListUtil] individual data cannot be empty")
        	} else {
                if (!stringList.contains(str)) {
                	stringList.add(str)
                }
        	}
        }
        return String.join(stringList.toArray(), delimiter: " ")
    }

    /**
     * 把字符串参数已空格为分隔符，转换成字符串集合
     * 
     * @param spaceDelimitedStr 以空格分隔的字符串
     * @return 字符串集合
     */
    public static func stringToSet(spaceDelimitedStr: String): Set<String> {
        var stringSet: TreeSet<String> = TreeSet<String>()
        var iter = spaceDelimitedStr.lazySplit(" ")
        while (true) {
            match (iter.next()) {
                case Some(str) => stringSet.add(str)
                case None => break
            }
        }
        return stringSet
    }
}