// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DiyalogSwiftPackages",
    platforms: [.iOS(.v14)],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "DiyalogSwiftPackages",
            targets: ["DiyalogSwiftPackages","DiyalogEngine","WebRTC"]),
        // Same as above without WebRTC, for apps that bring their own WebRTC.framework.
        .library(
            name: "DiyalogSwiftPackagesWithoutWebRTC",
            targets: ["DiyalogSwiftPackages","DiyalogEngine"]),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages this package depends on.
        .target(
            name: "DiyalogSwiftPackages",
            dependencies: []),
        .testTarget(
            name: "DiyalogSwiftPackagesTests",
            dependencies: ["DiyalogSwiftPackages"]),
        .binaryTarget(
            name: "DiyalogEngine",
            url: "https://diyalog.im/releases/DiyalogEngine/5.16.0/DiyalogEngine.zip",
            checksum: "1e189328dc1fb12b35576043aeff9a9e7d687e401908009f79fe4160c43f8c89"
        ),
        .binaryTarget(
            name: "WebRTC",
            url: "https://diyalog.im/releases/WebRTC/156.8078.0/WebRTC.zip",
            checksum: "e6accfd4f62cb9f031dc2399b390dce6a30f977120a18bbe7c055391437eeb4f"
        )
    ]
)
