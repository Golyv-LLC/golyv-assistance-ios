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
            url: "https://github.com/Golyv-LLC/golyv-assistance-ios/releases/download/1.0.0-rc.1/GolyvAssistance-1.0.0-rc.1.xcframework.zip",
            checksum: "d41847bd3f91225dfdf060ec1211f3dea341346fbf272e3c11f701b11a4f214e"
        ),
    ]
)
