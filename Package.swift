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
        .package(url: "https://github.com/hyperbidsdk-packages/HyperbidToolsMCSDK_SPM.git", from: "4.2.12"),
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
            url: "https://topon-sdk-release.oss-cn-hangzhou.aliyuncs.com/MCSDK/iOS/v4.2.12/overseas/sdks/MCSDKAdmobAdapter-1313.0.0.zip",
            checksum: "5ac1701a577002024c13b284f698b4f3ce7ec1d1f54331f11ce314ad463a96a0"
        )
    ]
)
