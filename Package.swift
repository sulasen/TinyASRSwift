// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TinyASRSwift",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "TinyASR", targets: ["TinyASR"]),
        .executable(name: "tinyasr-transcribe", targets: ["TinyASRCLI"]),
        .executable(name: "tinyasr-benchmark", targets: ["TinyASRBenchmark"]),
    ],
    targets: [
        .binaryTarget(name: "CTinyASRBinary", path: "Vendor/CTinyASR.xcframework"),
        .target(name: "CTinyASR", dependencies: ["CTinyASRBinary"], path: "Sources/CTinyASR"),
        .target(name: "TinyASR", dependencies: ["CTinyASR"], linkerSettings: [
            .linkedFramework("Security"), .linkedLibrary("iconv"),
        ]),
        .executableTarget(name: "TinyASRCLI", dependencies: ["TinyASR"]),
        .executableTarget(name: "TinyASRBenchmark", dependencies: ["TinyASR"]),
        .testTarget(name: "TinyASRTests", dependencies: ["TinyASR", "CTinyASR"]),
    ]
)
