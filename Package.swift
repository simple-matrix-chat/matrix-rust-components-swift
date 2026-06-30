// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription
let checksum = "4205a0f6ff1e9d64d5cb7d141271a949f90c75e5a9cd41093ae3e506c29379f6"
let version = "26.04.01-api-aliases-e2ee.1"
let url = "https://gitlab.com/venz-production/matrix-rust-components-swift/-/releases/\(version)/downloads/MatrixSDKFFI.xcframework.zip"
let package = Package(
    name: "MatrixRustSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(name: "MatrixRustSDK", type: .dynamic, targets: ["MatrixRustSDK"]),
    ],
    targets: [
        .binaryTarget(name: "MatrixSDKFFI", url: url, checksum: checksum),
        .target(name: "MatrixRustSDK", dependencies: [.target(name: "MatrixSDKFFI")])
    ]
)
