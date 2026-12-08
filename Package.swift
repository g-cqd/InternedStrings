// swift-tools-version: 6.3

import CompilerPluginSupport
import PackageDescription

let strictSettings: [SwiftSetting] = [
    .strictMemorySafety(),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault")
]

let package = Package(
    name: "Obfuscation",
    platforms: [
        .iOS(.v18), .macOS(.v15), .tvOS(.v18), .watchOS(.v11), .visionOS(.v2), .macCatalyst(.v18)
    ],
    products: [
        .library(name: "Obfuscation", targets: ["Obfuscation"]),
        .library(name: "ObfuscationRuntime", targets: ["ObfuscationRuntime"]),
        /// Deprecated compatibility product for `InternedStrings` callers (`@Interned`, `#Interned`,
        /// `#InlinedInterned`). Scheduled for removal after **2027-05-30**.
        .library(name: "InternedStrings", targets: ["InternedStrings"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "603.0.0" ..< "605.0.0")
    ],
    targets: [
        .macro(
            name: "ObfuscationMacros",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftDiagnostics", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax")
            ]
        ),
        .target(
            name: "ObfuscationRuntime",
            swiftSettings: strictSettings
        ),
        .target(
            name: "Obfuscation",
            dependencies: ["ObfuscationRuntime", "ObfuscationMacros"],
            swiftSettings: strictSettings
        ),
        .target(
            name: "InternedStrings",
            dependencies: ["Obfuscation", "ObfuscationMacros"],
            swiftSettings: strictSettings
        ),
        .testTarget(
            name: "ObfuscationTests",
            dependencies: [
                "Obfuscation",
                "ObfuscationRuntime",
                "InternedStrings",
                "ObfuscationMacros",
                .product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax")
            ]
        )
    ],
    swiftLanguageModes: [.v6]
)
