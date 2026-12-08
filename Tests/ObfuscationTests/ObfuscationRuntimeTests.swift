import ObfuscationRuntime
import Testing

@Suite("ObfuscationRuntime standalone decoder")
struct ObfuscationRuntimeTests {
    private static func splitMix64Next(_ state: inout UInt64) -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    private static func encode(_ bytes: [UInt8], key: UInt64) -> [UInt8] {
        let count = bytes.count
        guard count > 0 else { return [] }

        var shuffleState = key ^ 0xA5A5_A5A5_A5A5_A5A5
        var permutation = Array(0 ..< count)
        for index in stride(from: count - 1, through: 1, by: -1) {
            permutation.swapAt(index, Int(splitMix64Next(&shuffleState) % UInt64(index + 1)))
        }

        var streamState = key ^ 0x5A5A_5A5A_5A5A_5A5A
        var output = [UInt8](repeating: 0, count: count)
        for index in 0 ..< count {
            output[index] = bytes[permutation[index]] ^ UInt8(truncatingIfNeeded: splitMix64Next(&streamState))
        }
        return output
    }

    private static func encode(_ text: String, keys: [UInt64]) -> [UInt8] {
        keys.reduce(Array(text.utf8)) { current, key in encode(current, key: key) }
    }

    @Test func singleKeyRoundTrip() {
        let plain = "sample-runtime-payload-0123456789"
        let key: UInt64 = 0x1234_5678_9ABC_DEF0
        let encoded = Self.encode(Array(plain.utf8), key: key)
        #expect(encoded != Array(plain.utf8))
        #expect(SI.v(encoded, key) == plain)
    }

    @Test func layeredKeysRoundTrip() {
        let plain = "layered-utf8-payload-é-🚀-35-bytes!"
        let keys: [UInt64] = [0x0123_4567_89AB_CDEF, 0xFEDC_BA98_7654_3210]
        let encoded = Self.encode(plain, keys: keys)
        #expect(encoded != Array(plain.utf8))
        #expect(SI.v(encoded, keys) == plain)
    }

    @Test func emptyPayloadDecodesToEmptyString() {
        #expect(SI.v([], 0x42) == "")
        #expect(SI.v([], [0x42, 0x99]) == "")
    }
}
