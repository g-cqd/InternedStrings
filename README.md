# Obfuscation

Compile-time string obfuscation macros for Swift 6 (`#Obfuscated`, `@Obfuscated`, `#InlinedObfuscated`).

Replaces `InternedStrings` (previously shipped inside `Aemi-Studio/aemi` and `g-cqd/InternedStrings`).

## Usage

```swift
import Obfuscation

enum Selectors {
    @Obfuscated static var setFrame = "_privateSetFrame:"
    @Obfuscated("_privateGetBounds") static var getBounds: String
}

let selector = #Obfuscated("_privateSetFrame:")
let layered = #Obfuscated("sensitive", strategy: .layered)
let inlined = #InlinedObfuscated("inline-decoded")
```

### Runtime Decoder Only (`ObfuscationRuntime`)

If a target only needs the runtime decoder (`SI.v(_:_:)`) for pre-encoded byte payloads without building the macro
plugin or `swift-syntax`, depend on the `ObfuscationRuntime` product:

```swift
import ObfuscationRuntime

let decoded = SI.v(bytes, keys)
```

## Deprecation & Breaking-Change Deadline (`InternedStrings`)

> **Breaking-change deadline: 2027-05-30**
>
> The `InternedStrings` product, `@Interned`, `#Interned`, `#InlinedInterned`, and `InternedStrategy` remain
> available as `@available(*, deprecated)` compatibility shims and are mirrored to `https://github.com/g-cqd/InternedStrings`
> through **2027-05-30**. After **2027-05-30**, the `InternedStrings` product and macros will be removed; migrate to
> `import Obfuscation` and `#Obfuscated` / `@Obfuscated` / `#InlinedObfuscated`.
