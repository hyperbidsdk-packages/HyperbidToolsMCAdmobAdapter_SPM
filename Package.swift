// swift-tools-version:5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.
//  Copyright © 2026 Hyperbid. All rights reserved.

import PackageDescription

let package = Package(
    name: "HyperbidToolsMCAdmobAdapter",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "HyperbidToolsMCAdmobAdapter",
            targets: ["HyperbidToolsMCAdmobAdapterTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/hyperbidsdk-packages/HyperbidToolsMCSDK_SPM.git", from: "4.2.13"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", exact: "13.13.0")
    ],
    targets: [
        .target(
            name: "HyperbidToolsMCAdmobAdapterTarget",
            dependencies: [
                "HyperbidToolsMCAdmobAdapterBinary",
                .product(name: "HyperbidToolsMCSDK", package: "HyperbidToolsMCSDK_SPM"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ],
            path: "Sources/HyperbidToolsMCAdmobAdapterWrapper"
        ),
        .binaryTarget(
            name: "HyperbidToolsMCAdmobAdapterBinary",
            url: "https://topon-sdk-release.oss-cn-hangzhou.aliyuncs.com/MCSDK/iOS/v4.2.13/overseas/sdks/MCSDKAdmobAdapter-1313.0.1.zip",
            checksum: "c28e8cfc8a68826e64015a1b7cec1c3c145eb703d266f870c166887b15d76359"
        )
    ]
)
