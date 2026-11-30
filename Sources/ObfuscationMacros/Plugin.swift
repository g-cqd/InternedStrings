import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct ObfuscationPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        ObfuscatedMacro.self
    ]
}
