// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "applovin_max",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(name: "applovin-max", targets: ["applovin_max"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // CocoaPods（applovin_max.podspec）と同じ版に固定する
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.6.3")
    ],
    targets: [
        .target(
            name: "applovin_max",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package")
            ],
            cSettings: [
                .headerSearchPath("include/applovin_max")
            ]
        )
    ]
)
