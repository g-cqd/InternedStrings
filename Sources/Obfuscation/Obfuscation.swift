@_exported public import ObfuscationRuntime

// MARK: - Obfuscation Macro Declarations

/// Curated strategies for compile-time string obfuscation macros.
public enum ObfuscationStrategy: Sendable {
    /// Single-pass Fisher-Yates permutation + SplitMix64 XOR keystream.
    case standard

    /// Two independent passes of the standard strategy with distinct keys.
    case layered
}

/// Marks a `String` property for compile-time string obfuscation.
///
/// ```swift
/// enum Selectors {
///     @Obfuscated static var setFrame = "_privateSetFrame:"
///     @Obfuscated("_privateGetBounds") static var getBounds
/// }
/// ```
@attached(accessor)
public macro Obfuscated(_ value: String) =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Marks a `String` property for compile-time string obfuscation using its initializer literal.
@attached(accessor)
public macro Obfuscated() =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an obfuscated string literal inline.
///
/// ```swift
/// let selector = #Obfuscated("_privateSetFrame:")
/// ```
@freestanding(expression)
public macro Obfuscated(_ value: String) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an obfuscated string literal inline using a curated strategy.
@freestanding(expression)
public macro Obfuscated(_ value: String, strategy: ObfuscationStrategy) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an array of obfuscated string literals inline.
@freestanding(expression)
public macro Obfuscated(_ values: [String]) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an array of obfuscated string literals inline using a curated strategy.
@freestanding(expression)
public macro Obfuscated(_ values: [String], strategy: ObfuscationStrategy) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an obfuscated string literal inline without routing through the shared decoder (`SI.v`).
@freestanding(expression)
public macro InlinedObfuscated(_ value: String) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an obfuscated string literal inline with an inlined decode path and curated strategy.
@freestanding(expression)
public macro InlinedObfuscated(_ value: String, strategy: ObfuscationStrategy) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an array of obfuscated string literals inline with an inlined decode path.
@freestanding(expression)
public macro InlinedObfuscated(_ values: [String]) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Resolves an array of obfuscated string literals inline with an inlined decode path and curated strategy.
@freestanding(expression)
public macro InlinedObfuscated(_ values: [String], strategy: ObfuscationStrategy) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )
