// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "apple-string-catalog",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Apple String Catalog", targets: ["Apple String Catalog"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/apple-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/unicode-cldr", branch: "main"),
    ],
    targets: [
        .target(
            name: "Apple String Catalog",
            dependencies: [
                .product(name: "Apple", package: "apple-publications"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "Unicode CLDR", package: "unicode-cldr"),
            ]
        ),
        .testTarget(
            name: "Apple String Catalog Tests",
            dependencies: [
                .target(name: "Apple String Catalog"),
                .product(name: "Apple", package: "apple-publications"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "Unicode CLDR", package: "unicode-cldr"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
