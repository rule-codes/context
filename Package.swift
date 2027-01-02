// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "context",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Context", targets: ["Context"]),
        .library(name: "Context Test Support", targets: ["Context Test Support"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Context",
            dependencies: [],
            path: "Sources/Context"
        ),
        .target(
            name: "Context Test Support",
            dependencies: [
                .target(name: "Context")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Context Tests",
            dependencies: [
                .target(name: "Context"),
                .target(name: "Context Test Support"),
            ],
            path: "Tests/Context Tests"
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
