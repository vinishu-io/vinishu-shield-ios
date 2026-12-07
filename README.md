# Vinishu Shield for iOS (Swift Package Manager)

Official Swift Package Manager distribution manifest for **Vinishu Shield** (iOS 15+, Swift 5.9+).

This public repository contains only the SwiftPM manifest, license, and third-party notices.
Both compiled XCFrameworks (`VinishuShield.xcframework` and `VinishuShieldCore.xcframework`)
are downloaded from `https://packages.vinishu.io` using your organization's `sdk_download`
token and verified by SwiftPM against their SHA-256 checksums.

## 1. Configure `~/.netrc`

Create an API key with the `sdk_download` scope in the [Vinishu Dashboard](https://dashboard.vinishu.io), then run once on your Mac (and in CI):

```bash
read -r -s -p 'VINISHU_PACKAGES_TOKEN: ' VINISHU_PACKAGES_TOKEN; printf '\n'
umask 077
touch "$HOME/.netrc"
chmod 600 "$HOME/.netrc"
printf '\nmachine packages.vinishu.io login token password %s\n' "$VINISHU_PACKAGES_TOKEN" >> "$HOME/.netrc"
```

## 2. Add the package in Xcode

1. Open **File → Add Package Dependencies…**
2. Enter: `https://github.com/vinishu-io/vinishu-shield-ios`
3. Set the dependency rule to **Up to Next Minor Version** from `0.6.0` (or **Exact Version** `0.6.0`).
4. Add the **`VinishuShield`** library product to your app target (not app extensions).

Or in `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/vinishu-io/vinishu-shield-ios.git", from: "0.6.0"),
]
```

## 3. Updating to newer releases

In Xcode, choose **File → Packages → Update to Latest Package Versions**.

## Documentation & Terms

- Integration guide: [https://dashboard.vinishu.io/docs/en/v1/shield/ios](https://dashboard.vinishu.io/docs/en/v1/shield/ios)
- License & Terms (AGB + Annex 4): [https://dashboard.vinishu.io/legal](https://dashboard.vinishu.io/legal)
