// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "pointfreeco-swift-identified-collections",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IdentifiedCollections", targets: ["IdentifiedCollections"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-forks/apple-swift-collections", branch: "main")
    ],
    targets: [
        .target(
            name: "IdentifiedCollections",
            dependencies: [
                .product(name: "OrderedCollections", package: "apple-swift-collections")
            ]
        ),
        .testTarget(
            name: "IdentifiedCollectionsTests",
            dependencies: [
                .target(name: "IdentifiedCollections")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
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
