// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "MermaidKit",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "MermaidKit",
            targets: ["MermaidKit"]
        )
    ],
    targets: [
        .target(
            name: "MermaidKit"
        ),
        .testTarget(
            name: "MermaidKitTests",
            dependencies: ["MermaidKit"]
        )
    ]
)

