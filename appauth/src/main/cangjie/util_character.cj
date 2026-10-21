package appauth


// '0'-'9': 48-57
let CHAR_0: Int64 = 48
let CHAR_9: Int64 = 57

// 'a'-'z': 97-122
let CHAR_a: Int64 = 97
let CHAR_z: Int64 = 122

// 'A'-'Z': 65-90
let CHAR_A: Int64 = 65
let CHAR_Z: Int64 = 90

let CHAR_SPACE: Int64 = 32 // ' '：32
let CHAR_B1: Int64 = 45 // '-'：45
let CHAR_B2: Int64 = 95 // '_'：95
let CHAR_B3: Int64 = 46 // '.'：46
let CHAR_B4: Int64 = 42 // '*'：42


/**
 * 字符工具类
 * @since 0.37.2
 */
class CharacterUtil  {

    // 用于字符串转换的最小基数
    public static let MIN_RADIX: Int64 = 2

    // 用于字符串转换的最大基数
    public static let MAX_RADIX: Int64 = 36

    protected static func forDigit(digit: Int64, radix: Int64): Rune {
        if ((digit >= radix) || (digit < 0)) {
            return r'\0' // NUT - 控制字符，ASK码表的第一位
        }
        if ((radix < CharacterUtil.MIN_RADIX) || (radix > CharacterUtil.MAX_RADIX)) {
            return r'\0'
        }
        if (digit < 10) {
            return Rune(CHAR_0 + digit)
        }
        return Rune(CHAR_a - 10 + digit)
    }
}