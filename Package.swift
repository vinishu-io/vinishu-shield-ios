// swift-tools-version:5.9
//
// Vinishu Shield 0.6.0 for iOS. Both the Swift SDK framework and the native core XCFramework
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
            url: "https://packages.vinishu.io/ios/0.6.0/VinishuShield-0.6.0.xcframework.zip",
            checksum: "2bf0ae4ed187abc9a5f4431e72ab2ed2c5a4ac0783e74fc5386bdb9d67669d47"
        ),
        .binaryTarget(
            name: "VinishuShieldCore",
            url: "https://packages.vinishu.io/ios/0.6.0/VinishuShieldCore-0.6.0.xcframework.zip",
            checksum: "8bda88248c0e72aabe16b45e2413b33d8046b351afd5780a33449e144a1fc7aa"
        ),
    ]
)
