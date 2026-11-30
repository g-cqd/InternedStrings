@_exported public import Obfuscation

// MARK: - Deprecated InternedStrings Compatibility Shims (Removal Deadline: 2027-05-30)

/// Deprecated alias for ``ObfuscationStrategy``.
@available(
    *,
    deprecated,
    renamed: "ObfuscationStrategy",
    message: "Import Obfuscation and use ObfuscationStrategy. InternedStrings will be removed after 2027-05-30."
)
public typealias InternedStrategy = ObfuscationStrategy

/// Deprecated compatibility macro. Migrate to `@Obfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use @Obfuscated(_:). InternedStrings will be removed after 2027-05-30."
)
@attached(accessor)
public macro Interned(_ value: String) =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `@Obfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use @Obfuscated. InternedStrings will be removed after 2027-05-30."
)
@attached(accessor)
public macro Interned() =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#Obfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #Obfuscated(_:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro Interned(_ value: String) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#Obfuscated(_:strategy:)` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #Obfuscated(_:strategy:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro Interned(_ value: String, strategy: ObfuscationStrategy) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#Obfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #Obfuscated(_:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro Interned(_ values: [String]) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#Obfuscated(_:strategy:)` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #Obfuscated(_:strategy:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro Interned(_ values: [String], strategy: ObfuscationStrategy) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#InlinedObfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #InlinedObfuscated(_:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro InlinedInterned(_ value: String) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#InlinedObfuscated(_:strategy:)` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message:
        "Import Obfuscation and use #InlinedObfuscated(_:strategy:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro InlinedInterned(_ value: String, strategy: ObfuscationStrategy) -> String =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#InlinedObfuscated` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message: "Import Obfuscation and use #InlinedObfuscated(_:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro InlinedInterned(_ values: [String]) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )

/// Deprecated compatibility macro. Migrate to `#InlinedObfuscated(_:strategy:)` from `Obfuscation` before 2027-05-30.
@available(
    *,
    deprecated,
    message:
        "Import Obfuscation and use #InlinedObfuscated(_:strategy:). InternedStrings will be removed after 2027-05-30."
)
@freestanding(expression)
public macro InlinedInterned(_ values: [String], strategy: ObfuscationStrategy) -> [String] =
    #externalMacro(
        module: "ObfuscationMacros",
        type: "ObfuscatedMacro"
    )
