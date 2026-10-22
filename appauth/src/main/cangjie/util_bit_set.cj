/**
 * @file The file declars the BitSet class.
 */
package appauth

class BitSet {

    private static let ADDRESS_BITS_PER_WORD: Int64 = 6

    private var words: Array<Int64>
    private var wordsInUse: Int64 = 0

    private var sizeIsSticky: Bool = false

    protected init(nbits: Int64) {
        if (nbits < 0) {
            throw Exception("nbits < 0: ${nbits}")
        }
        this.sizeIsSticky = true
        this.words = Array<Int64>(wordIndex(nbits - 1) + 1, repeat: 0)
    }

    private static func wordIndex(bitIndex: Int64): Int64 {
        return bitIndex >> ADDRESS_BITS_PER_WORD
    }

    protected func set(bits: Int64): Unit {
        var bitIndex: Int64 = bits
        if (bitIndex < 0) {
            throw IndexOutOfBoundsException("bitIndex < 0: ${bitIndex}")
        }

        let wordIndex: Int64 = wordIndex(bitIndex)
        expandTo(wordIndex)

        if (bitIndex > 63) {
            bitIndex = bitIndex % 64
        }
        words[wordIndex] |= (1 << bitIndex)
    }

    protected func get(bits: Int64): Bool {
        var bitIndex: Int64 = bits
        if (bitIndex < 0) {
            throw IndexOutOfBoundsException("bitIndex < 0: ${bitIndex}")
        }

        let wordIndex: Int64 = wordIndex(bitIndex)
        if (bitIndex > 63) {
            bitIndex = bitIndex % 64
        }
        return (wordIndex < wordsInUse) && ((words[wordIndex] & (1 << bitIndex)) != 0)
    }

    private func expandTo(wordIndex: Int64): Unit {
        let wordsRequired: Int64 = wordIndex + 1
        if (this.wordsInUse < wordsRequired) {
            ensureCapacity(wordsRequired)
            this.wordsInUse = wordsRequired
        }
    }

    private func ensureCapacity(wordsRequired: Int64): Unit {
        let len: Int64 = words.size
        if (len < wordsRequired) {
            var request: Int64 = 2 * len
            if (request < wordsRequired) {
                request = wordsRequired
            }
            let arr: Array<Int64> = Array<Int64>(request, repeat: 0)
            this.words.copyTo(arr, 0, 0, len)
            this.words = arr
            this.sizeIsSticky = false
        }
    }
}
