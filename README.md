# RixEngine Mobile Ads SDK for iOS

English | [中文](README_ZH.md)

[![CocoaPods](https://img.shields.io/badge/CocoaPods-Git%20Tag-4C6FFF)](https://github.com/rixenginesdk/RixEngine-iOS-SDK)
[![iOS](https://img.shields.io/badge/iOS-15.0%2B-000000?logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Swift](https://img.shields.io/badge/Swift-5.0%2B-F05138?logo=swift&logoColor=white)](https://swift.org)
[![SPM](https://img.shields.io/badge/SPM-Compatible-4C6FFF)](Package.swift)
[![License](https://img.shields.io/badge/License-MIT-4C6FFF)](LICENSE)

> **v2.4.0 Stable** · Stronger video-ad capabilities, broader Banner compatibility, and safer web ads

**Welcome to the RixEngine Mobile Ads SDK for iOS** — helping you monetize mobile applications efficiently while strictly following the **minimal external dependency principle**.

The core SDK is distributed with zero third-party dependencies via CocoaPods and Swift Package Manager (SPM). Mediation adapters are decoupled as open-source code in [`Sources/custom_adapter/`](Sources/custom_adapter), allowing you to integrate only what you need with full control over third-party ad network versions.

---

## 📌 SKAdNetwork IDs

Both demo projects in this repository already ship a complete identifier configuration in their `Info.plist`: **243 unique identifiers** in total (**235** `*.skadnetwork` + **8** `*.adattributionkit`). `SKAdNetworkItems` contains all **243** entries, and `AdNetworkIdentifiers` additionally lists the **8** `*.adattributionkit` identifiers (duplication across the two keys is allowed). Copy both keys into your own app's `Info.plist` when integrating the SDK so that attribution works as expected.

- **Full list & copy-ready plist snippet**: [SKAdNetworkIDs.md](SKAdNetworkIDs.md) ([中文](SKAdNetworkIDs_ZH.md))
- **Demo references**: [`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo/Info.plist`](Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo/Info.plist) · [`Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo/Info.plist`](Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo/Info.plist)

---

## ✨ What's New in v2.4.0

v2.4.0 focuses on video ad protocol capabilities, Banner web-creative compatibility, and web-ad click security and runtime stability.

### 🎬 Core Feature Upgrades

- **Enhanced video ad capabilities**: Expanded support for standard video ad protocols, added dynamic action-call (CTA) button copy configuration, and improved Viewable Impression tracking — boosting engagement conversion and attribution accuracy.
- **Improved Banner ad compatibility**: Optimized adaptation and rendering for rich-media and complex web-based Banner creatives, improving display completeness and fill performance.

### 🔐 Compliance & Data

- **Click Conversion Flow Optimization**: Improved click-opening and fallback navigation for Banner, Interstitial, and Splash ads to reduce duplicate redirects and make the click conversion flow more complete and reliable.
- **Privacy Manifest Updates**: Added tracking status, tracking-domain declarations, the precise-location data type, and the file-timestamp API declaration to the privacy manifest, refining attribution and privacy compliance configuration for more reliable App Store submission and review.

### 🛡️ Security, Performance & Stability

- **Web Ad Security Hardening**: Improved the WebView click-guard and fallback mechanism to further strengthen click-validity checks and interaction security, helping keep ad display and interactions secure and stable.
- **Integration & Runtime Stability**: Expanded custom URL scheme detection; resolved audio-session concurrency isolation and deprecated API warnings for `regionCode`, `WKWebView`, and related APIs; refined module maps; standardized User ID output to reduce host-app integration warnings and improve troubleshooting.

📄 **Full release notes**: [简体中文](release_docs/v2.4.0.zh.html) · [English](release_docs/v2.4.0.en.html)

---

## 🎯 Supported Ad Formats

| Ad Format | Use Case |
| :--- | :--- |
| **Splash** | Full-screen impression at app launch to capture first-glance attention |
| **Interstitial** | Natural transition points such as page switches or level completions |
| **Rewarded Video** | Opt-in video viewing in exchange for in-app rewards, balancing UX and revenue |
| **Banner** | Persistent top or bottom placement for continuous exposure |
| **Native** | Customizable layout that blends naturally into your app's feed |

---

## 🚀 Integration Guide

### Requirements

| Item | Requirement |
| :--- | :--- |
| **Xcode** | 16.0 or later |
| **iOS** | 15.0 or later |
| **Swift** | 5.0 or later |
| **CocoaPods** | 1.16 or later (if using CocoaPods) |

### 1. CocoaPods (Git Repository & Tag)

> **Important Notice on CocoaPods Trunk Availability**:
> The official [CocoaPods Specs Repo (Trunk)](https://blog.cocoapods.org/CocoaPods-Specs-Repo/) became permanently read-only on **December 2, 2026**. **`v2.4.0` will not be published to CocoaPods Trunk**, so install it directly from this Git repository and release tag (or use SPM below). Earlier releases remain available on Trunk; new releases will continue to be distributed through Git tags.

Add the pod with the repository and release tag:

```ruby
platform :ios, '15.0'
use_frameworks!

target 'YourApp' do
  pod 'RixEngineAds', :git => 'https://github.com/rixenginesdk/RixEngine-iOS-SDK.git', :tag => '2.4.0'
end
```

Then run:

```shell
pod install
```

### 2. Swift Package Manager (SPM)

Swift Package Manager requires Xcode 16.0 or later. In Xcode, choose **File → Add Package Dependencies…** and enter the repository URL:

```text
https://github.com/rixenginesdk/RixEngine-iOS-SDK.git
```

Select the package product:
- `RixEngineAds`: Core SDK (zero external dependencies).

For mediation networks, add the official SPM packages provided by each network. In particular, TopOn (AnyThink) now ships an official SPM package, [`topon-packages/TPNiOS_SPM`](https://github.com/topon-packages/TPNiOS_SPM) (product `TPNiOS`, module `AnyThinkSDK`), which is consumed by the Swift SPM demo. See [Mediation Adapters Integration](#-mediation-adapters-integration) for adapter setup and version notes.

### 3. Manual Integration

If you prefer direct binary integration:
1. Copy `Sources/AlxAds.xcframework` into your project.
2. In your application target settings under **General → Frameworks, Libraries, and Embedded Content**, add `AlxAds.xcframework` and select **Embed & Sign**.

---

## 🔌 Mediation Adapters Integration

To adhere to the **minimal external dependency principle**, mediation adapters are decoupled from the SDK package distribution. The adapter source code is provided in [`Sources/custom_adapter/`](Sources/custom_adapter) in both **Swift** and **Objective-C**:

| Mediation Platform | Swift Adapter Directory | Objective-C Adapter Directory | SDK Integration Used by the Demos |
| :--- | :--- | :--- | :--- |
| **Google AdMob / GAM** | `Sources/custom_adapter/AdmobAdapter/Swift/` | `Sources/custom_adapter/AdmobAdapter/Objc/` | SPM `GoogleMobileAds` 13.13.0 (Swift demo) / CocoaPods `Google-Mobile-Ads-SDK` 13.13.0 (ObjC demo) |
| **AppLovin MAX** | `Sources/custom_adapter/MaxAdapter/Swift/` | `Sources/custom_adapter/MaxAdapter/Objc/` | SPM `AppLovinSDK` 13.7.1 (Swift demo) / CocoaPods `AppLovinSDK` 13.7.1 (ObjC demo) |
| **TopOn (AnyThink)** | `Sources/custom_adapter/TopOnAdapter/Swift/6.5.x/` | `Sources/custom_adapter/TopOnAdapter/Objc/6.5.x/` | SPM `TPNiOS_SPM` 6.5.94 (Swift demo) / CocoaPods `TPNiOS` 6.6.20 (ObjC demo) |
| **Unity LevelPlay** | `Sources/custom_adapter/UnityLevelPlayAdapter/Swift/` | `Sources/custom_adapter/UnityLevelPlayAdapter/Objc/` | SPM `LevelPlay-Swift-Package` 9.8.0 (Swift demo) / CocoaPods `IronSourceSDK` 9.8.0.0 (ObjC demo) |

### Official SPM Packages (TopOn and Other Mediation SDKs)

TopOn (AnyThink) now provides an official SPM package:

- **Repository**: [https://github.com/topon-packages/TPNiOS_SPM](https://github.com/topon-packages/TPNiOS_SPM)
- **Product**: `TPNiOS`
- **Module**: `AnyThinkSDK`

The Swift SPM demo (`RixAdsSDKDemo`) consumes this package directly via SPM, alongside the official Google AdMob, AppLovin MAX, and Unity LevelPlay SPM packages. Its target also compiles the Swift custom adapters from `Sources/custom_adapter/` (AdMob, MAX, TopOn 6.5.x, and LevelPlay), and links the optional TopOn Smartdigimkt adapter package `TPNMediationAdxSmartdigimktAdapter_SPM` (`TPNMediationAdxSmartdigimktAdapter` 60587.2.10, which resolves `SmartdigimktSDK` 6.5.87).

> **TopOn version note**: The latest official TopOn SPM tag is currently **`6.5.94`** (pinned by the Swift SPM demo), while the latest CocoaPods release is **`6.6.20`** (pinned by the Objective-C CocoaPods demo). The official SPM package currently lags the CocoaPods release, so the two demos intentionally use different TopOn versions. If your app requires TopOn `6.6.20`, integrate it via CocoaPods (as in `RixEnginePodDemo`); the SPM demo will move to newer tags as TopOn publishes them.

The exact pins live in [`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj/project.pbxproj`](Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj/project.pbxproj) (SPM) and [`Examples/Podfile`](Examples/Podfile) (CocoaPods).

### How to Use Adapters

1. Add the corresponding mediation platform SDK to your project via CocoaPods or SPM (e.g., `Google-Mobile-Ads-SDK`, `AppLovinSDK`, `TPNiOS`, or `IronSourceSDK`).
2. Drag and drop the adapter directory corresponding to your preferred language (Swift or Objective-C) into your Xcode project.
3. Configure your mediation platform waterfall or custom event mapping using the adapter class names.

> **Note**: For any given mediation network, do not include both the Swift and Objective-C adapter implementations in the same target, as they register identical runtime class names.

---

## ⚡ Importing and Initializing the SDK

The pod / SPM package name is `RixEngineAds`, while the module name is `AlxAds`.

### Swift

```swift
import AlxAds

// Initialize the SDK
AlxSdk.initializeSDK(token: "YOUR_TOKEN", sid: "YOUR_SID", appId: "YOUR_APP_ID")
```

### Objective-C

```objc
#import <AlxAds/AlxAds-Swift.h>

// Initialize the SDK
[AlxSdk initializeSDKWithToken:@"YOUR_TOKEN" sid:@"YOUR_SID" appId:@"YOUR_APP_ID"];
```

---

## 📱 Unified Demo Workspace

All sample projects are consolidated into a single unified entry workspace: **[`Examples/RixEngineDemos.xcworkspace`](Examples/RixEngineDemos.xcworkspace)**, following the multi-project workspace pattern. The repository maintains two demos:

```text
Examples/
├── Podfile                        # CocoaPods configuration for the ObjC Pod demo only
├── RixEngineDemos.xcworkspace     # Unified entry point for both demos
├── SwiftDemo/
│   └── RixSDKSPMDemo/             # Swift SPM Demo — scheme `RixAdsSDKDemo`
└── ObjcDemo/
    └── RixSDKPodDemo/             # Objective-C CocoaPods Demo — scheme `RixEnginePodDemo`
```

- **`RixAdsSDKDemo`** (`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj`) — the primary Swift demo. It uses the local `RixEngineAds` Swift Package plus official SPM mediation packages for Google AdMob, AppLovin MAX, Unity LevelPlay, and TopOn (AnyThink, via `TPNiOS_SPM`). Custom mediation adapters are compiled directly from `Sources/custom_adapter/` (Swift versions for AdMob, MAX, TopOn 6.5.x, and LevelPlay). TopOn ad formats are included and testable here.
- **`RixEnginePodDemo`** (`Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo.xcodeproj`) — the Objective-C CocoaPods demo. It uses the `RixEngineAds` pod together with full mediation adapters, including TopOn (`TPNiOS` 6.6.20 and `TPNMediationAdxSmartdigimktAdapter` 6.5.87.2.1).

> **Note**: `Examples/Podfile` now configures only the Objective-C Pod demo (`RixEnginePodDemo`). The workspace `RixEngineDemos.xcworkspace` is the unified entry point for both demos.

### Running the Demos

1. `pod install` is only needed for the Objective-C CocoaPods demo (`RixEnginePodDemo`). If you only build the Swift SPM demo (`RixAdsSDKDemo`), you can skip this step — Xcode resolves its Swift packages automatically.
   ```shell
   cd Examples
   pod install
   ```
2. Open the unified workspace:
   ```shell
   open RixEngineDemos.xcworkspace
   ```
3. Choose one of the two schemes in Xcode:
   - **`RixAdsSDKDemo`**: Primary Swift demo — local Swift Package (`RixEngineAds`) + official SPM mediation packages (Google AdMob 13.13.0, AppLovin MAX 13.7.1, Unity LevelPlay 9.8.0, TopOn 6.5.94), compiling the Swift custom adapters from `Sources/custom_adapter/`.
   - **`RixEnginePodDemo`**: Objective-C CocoaPods demo — `RixEngineAds` pod + full mediation adapters, including TopOn (`TPNiOS` 6.6.20).

---

## 🛠️ Troubleshooting

### Multiple commands produce `AlxAds.framework`
This indicates the project has both manually embedded `AlxAds.xcframework` and integrated it via CocoaPods/SPM. Ensure only one integration method is used.

### Git clone fails with `Error in the HTTP2 framing layer`
Force HTTP/1.1 for CocoaPods installation:
```shell
pod cache clean RixEngineAds --all
GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=http.version GIT_CONFIG_VALUE_0=HTTP/1.1 pod install --repo-update
```

---

## 💬 Support

For technical support or inquiries, please contact [rix-sdk@rixengine.com](mailto:rix-sdk@rixengine.com).

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

If RixEngine SDK helps your app grow, please give us a Star ⭐!
