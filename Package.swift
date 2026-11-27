// swift-tools-version:5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LimelightSDKAppLovinAdapter",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "LimelightSDKAppLovinAdapter",
            targets: ["LimelightSDKAppLovinAdapterResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ProjectLimelight/limelight-sdk-spm.git", .upToNextMajor(from: "1.4.20")),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", .upToNextMajor(from: "13.0.0")),
    ],
    targets: [
        .binaryTarget(
            name: "LimelightSDKAppLovinAdapter",
            url: "https://limelight-sdk.s3.amazonaws.com/iOS/LimelightSDKAppLovinAdapter/1.4.20/LimelightSDKAppLovinAdapter.xcframework.zip",
            checksum: "e3b7e9215ccd2d90847f455556b8f69c072679d06340570a7285b723904bccb9",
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
