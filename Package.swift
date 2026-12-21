// swift-tools-version:5.9
//
// Vinishu Shield 0.6.1 for iOS. Both the Swift SDK framework and the native core XCFramework
// (device and simulator slices) are downloaded from packages.vinishu.io using your ~/.netrc
// credential and verified by SwiftPM against their SHA-256 checksums.
//
// Licence: Proprietary. Terms: Vinishu AGB and Anlage 4 (Mobile SDK), https://dashboard.vinishu.io/legal.
// THIRD-PARTY-NOTICES lists the open-source components linked into the SDK.

import PackageDescription

let package = Package(
    name: "VinishuShield",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "VinishuShield", targets: ["VinishuShield", "VinishuShieldCore"]),
    ],
    targets: [
        .binaryTarget(
            name: "VinishuShield",
            url: "https://packages.vinishu.io/ios/0.6.1/VinishuShield-0.6.1.xcframework.zip",
            checksum: "8068735b55dcdd92f625af9bf893289f6ac9f7e78366f57080349fc37a0d3cf9"
        ),
        .binaryTarget(
            name: "VinishuShieldCore",
            url: "https://packages.vinishu.io/ios/0.6.1/VinishuShieldCore-0.6.1.xcframework.zip",
            checksum: "e8d1b4bdad2d6b9ecc7c9ff8e729cdf0a0aaac8ef59a6dead145fdc1b7449860"
        ),
    ]
)
