import InternedStrings
import Obfuscation
import Testing

@Suite("Obfuscation & InternedStrings compatibility")
struct ObfuscationTests {
    enum Sample {
        @Obfuscated static var attachedLiteral = "_privateSelector:"
        @Obfuscated("_explicitArg:") static var attachedArg: String
    }

    @Test func obfuscatedMacrosRoundTrip() {
        #expect(Sample.attachedLiteral == "_privateSelector:")
        #expect(Sample.attachedArg == "_explicitArg:")
        #expect(#Obfuscated("hello world") == "hello world")
        #expect(#Obfuscated("layered secret", strategy: .layered) == "layered secret")
        #expect(#Obfuscated(["alpha", "beta"]) == ["alpha", "beta"])
        #expect(#InlinedObfuscated("inlined value") == "inlined value")
        #expect(#InlinedObfuscated(["x", "y"], strategy: .layered) == ["x", "y"])
    }

    @Test func deprecatedInternedMacrosStillRoundTrip() {
        #expect(#Interned("legacy selector") == "legacy selector")
        #expect(#Interned("legacy layered", strategy: .layered) == "legacy layered")
        #expect(#InlinedInterned("legacy inlined") == "legacy inlined")
    }
}
