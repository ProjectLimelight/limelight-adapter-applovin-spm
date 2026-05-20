// swift-tools-version:5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LimelightSDKAppLovinAdapter",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "LimelightSDKAppLovinAdapter",
            targets: ["LimelightSDKAppLovinAdapterResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Limelight/limelight-sdk-spm.git", .upToNextMajor(from: "0.1.0")),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", .upToNextMajor(from: "13.0.0")),
    ],
    targets: [
        .binaryTarget(
            name: "LimelightSDKAppLovinAdapter",
            url: "https://limelight-sdk.s3.amazonaws.com/iOS/LimelightSDKAppLovinAdapter/0.1.2/LimelightSDKAppLovinAdapter.xcframework.zip",
            checksum: "4294ec224d182dba2854e2133069f0cc1f9b54304880c3dd7e51eb54bf0fee6d",
        ),
        .target(
            name: "LimelightSDKAppLovinAdapterResources",
            dependencies: [
                .target(name:"LimelightSDKAppLovinAdapter"),
                .product(name: "LimelightSDK", package: "limelight-sdk-spm"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
            ],
        )
    ]
)