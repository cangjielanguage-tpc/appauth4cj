package appauth

/**
 * 键值对数据结构，用于存储键值对信息
 */
public class Pair {
    
    public let key: String
    public let value: String

    /**
     * 构造函数，创建一个键值对对象
     * 
     * @param key 键
     * @param value 值
     */
    public init(key: String, value: String) {
        this.key = key
        this.value = value
    }

    /**
     * 获取键
     * 
     * @return 键字符串
     */
    public func getKey(): String {
        return this.key
    }

    /**
     * 获取值
     * 
     * @return 值字符串
     */
    public func getValue(): String {
        return this.value
    }

    /**
     * 比较两个Pair对象是否相等
     * 
     * @param that 另一个Pair对象
     * @return 如果两个Pair对象的键和值都相等则返回true，否则返回false
     */
    public operator func ==(that: Pair): Bool {
        if (refEq(this, that)) {
            return true
        }
        return (that.getKey() == this.key) && (that.getValue() == this.value)
    }
}