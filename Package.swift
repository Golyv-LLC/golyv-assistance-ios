// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "GolyvAssistance",
    platforms: [.iOS("18.2")],
    products: [
        .library(name: "GolyvAssistance", targets: ["GolyvAssistance"]),
    ],
    targets: [
        .binaryTarget(
            name: "GolyvAssistance",
            url: "https://github.com/Golyv-LLC/golyv-assistance-ios/releases/download/1.0.0/GolyvAssistance-1.0.0.xcframework.zip",
            checksum: "ad4e60019d5f8640c0665fb4f14cd3bc30af7ff01bde50e91cd45ba9288046f9"
        ),
    ]
)
