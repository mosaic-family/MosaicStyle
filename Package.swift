// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MosaicStyle",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(name: "MosaicStyle", targets: ["MosaicStyle"]),
    ],
    targets: [
        .target(
            name: "MosaicStyle",
            path: "Sources/MosaicStyle"
        ),
        .testTarget(
            name: "MosaicStyleTests",
            dependencies: ["MosaicStyle"],
            path: "Tests/MosaicStyleTests"
        ),
    ]
)
