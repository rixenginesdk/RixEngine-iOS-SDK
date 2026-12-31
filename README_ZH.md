# RixEngine Mobile Ads SDK for iOS

中文 | [English](README.md)

[![CocoaPods](https://img.shields.io/badge/CocoaPods-Git%20Tag-4C6FFF)](https://github.com/rixenginesdk/RixEngine-iOS-SDK)
[![iOS](https://img.shields.io/badge/iOS-15.0%2B-000000?logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Swift](https://img.shields.io/badge/Swift-5.0%2B-F05138?logo=swift&logoColor=white)](https://swift.org)
[![SPM](https://img.shields.io/badge/SPM-Compatible-4C6FFF)](Package.swift)
[![License](https://img.shields.io/badge/License-MIT-4C6FFF)](LICENSE)

> **v2.4.0 稳定版** · 更强的视频广告能力、更完善的 Banner 兼容与更安全的 Web 广告体验

**欢迎使用 RixEngine Mobile Ads SDK for iOS** —— 助您高效变现移动应用。SDK 严格遵循**最小外部依赖原则**：核心 SDK 通过 CocoaPods 和 Swift Package Manager (SPM) 分发，零引入任何第三方依赖；各平台广告聚合适配器（Mediation Adapters）以源码形式开放于 [`Sources/custom_adapter/`](Sources/custom_adapter)，由开发者按需引入，完全掌控第三方广告平台版本。

---

## 📌 SKAdNetwork ID 列表

本仓库的两个示例工程均已在各自的 `Info.plist` 中内置完整的标识符配置：共 **243 个唯一标识符**（**235 个** `*.skadnetwork` + **8 个** `*.adattributionkit`）。其中 `SKAdNetworkItems` 包含全部 **243 条**，`AdNetworkIdentifiers` 额外列出 **8 个** `*.adattributionkit` 标识符（两个键之间允许重复）。接入 SDK 时，请将这两个配置项复制到你自己的 App 的 `Info.plist` 中，以确保归因正常工作。

- **完整列表与可直接复制的 plist 片段**：[SKAdNetworkIDs_ZH.md](SKAdNetworkIDs_ZH.md)（[English](SKAdNetworkIDs.md)）
- **示例工程参考位置**：[`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo/Info.plist`](Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo/Info.plist) · [`Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo/Info.plist`](Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo/Info.plist)

---

## ✨ 版本亮点

v2.4.0 聚焦视频广告标准协议能力升级、Banner 网页素材兼容优化，以及 Web 广告点击安全与运行稳定性提升。

### 🎬 核心功能升级

- **视频广告能力增强**：拓展视频广告标准协议支持，新增行动号召（CTA）按钮文案动态配置，并完善可见曝光（Viewable Impression）监测能力，提升交互转化与效果归因精准度。
- **Banner 广告兼容优化**：优化富媒体及复杂网页类 Banner 素材的适配与渲染机制，提升多样化广告创意的展示完整度与填充表现。

### 🔐 合规与数据能力

- **点击转化链路优化**：完善 Banner、插屏与开屏广告的点击打开与兜底跳转逻辑，减少重复跳转，提升点击转化链路的完整性与稳定性。
- **隐私清单配置更新**：补充隐私清单中的跟踪状态、跟踪域名、精确位置数据收集类型及文件时间戳 API 使用声明，完善归因及隐私合规配置，为应用上架与审核提供更稳妥的保障。

### 🛡️ 安全、性能与稳定性

- **Web 广告安全加固**：完善 WebView 点击风控与兜底机制，进一步提升点击有效性校验和交互安全防护能力，保障广告展示与交互过程安全稳定。
- **集成与运行稳定性优化**：扩展自定义跳转协议 scheme 识别，修复音频会话并发隔离及 `regionCode`、`WKWebView` 等废弃 API 警告，完善模块映射，规范 User ID 输出，降低宿主工程集成告警并提升联调效率。

📄 **完整版本说明**：[简体中文](release_docs/v2.4.0.zh.html) · [English](release_docs/v2.4.0.en.html)

---

## 🎯 广告样式

| 广告样式 | 适用场景 |
| :--- | :--- |
| **开屏广告 (Splash)** | 应用启动首屏曝光，抢占第一眼注意力 |
| **插屏广告 (Interstitial)** | 页面切换、关卡结束等自然停顿点 |
| **激励视频 (Rewarded Video)** | 观看视频换取奖励，兼顾体验与收益 |
| **横幅广告 (Banner)** | 常驻页面顶部或底部，持续曝光 |
| **原生广告 (Native)** | 自定义样式，自然融入信息流 |

---

## 🚀 集成指南

### 环境要求

| 项目 | 要求 |
| :--- | :--- |
| **Xcode** | 16.0 及以上 |
| **iOS** | 15.0 及以上 |
| **Swift** | 5.0 及以上 |
| **CocoaPods** | 1.16 及以上（若使用 CocoaPods） |

### 1. CocoaPods 集成（Git 仓库 + Tag）

> **关于 CocoaPods 官方源（Trunk）可用性说明**：
> [CocoaPods 官方 Specs 仓库（Trunk）](https://blog.cocoapods.org/CocoaPods-Specs-Repo/) 已于 **2026 年 12 月 2 日**起永久设为只读，**`v2.4.0` 不再发布至 CocoaPods Trunk**。请直接通过本仓库的 Git 地址与发布 Tag 集成（或使用下方的 SPM）。历史版本仍可从 Trunk 获取，后续新版本将继续通过 Git Tag 分发。

通过 Git 仓库与发布 Tag 引入：

```ruby
platform :ios, '15.0'
use_frameworks!

target 'YourApp' do
  pod 'RixEngineAds', :git => 'https://github.com/rixenginesdk/RixEngine-iOS-SDK.git', :tag => '2.4.0'
end
```

执行安装：

```shell
pod install
```

### 2. Swift Package Manager (SPM) 集成

要求 Xcode 16.0 及以上。在 Xcode 菜单中选择 **File → Add Package Dependencies…**，输入仓库地址：

```text
https://github.com/rixenginesdk/RixEngine-iOS-SDK.git
```

勾选 Product：
- `RixEngineAds`：SDK 核心二进制库（无任何第三方外部依赖）。

各聚合平台 SDK 可使用其官方提供的 SPM 包接入。特别地，TopOn（AnyThink）现已提供官方 SPM 包 [`topon-packages/TPNiOS_SPM`](https://github.com/topon-packages/TPNiOS_SPM)（Product `TPNiOS`，Module `AnyThinkSDK`），Swift SPM 示例工程已接入该包。适配器配置与版本说明详见[聚合平台适配（Mediation Adapters）](#-聚合平台适配mediation-adapters)。

### 3. 手动集成

1. 将 `Sources/AlxAds.xcframework` 拖入项目工程中。
2. 在 Target 设置的 **General → Frameworks, Libraries, and Embedded Content** 中，将 `AlxAds.xcframework` 设置为 **Embed & Sign**。

---

## 🔌 聚合平台适配（Mediation Adapters）

为谨遵最小外部依赖原则，各聚合平台的适配器均已从 Podspec 与 SPM 中解耦，以开源源码形式存放于 [`Sources/custom_adapter/`](Sources/custom_adapter)，均提供 **Swift** 与 **Objective-C** 双语言版本：

| 聚合平台 | Swift 适配器源码路径 | Objective-C 适配器源码路径 | 示例工程使用的 SDK 集成方式与版本 |
| :--- | :--- | :--- | :--- |
| **Google AdMob / GAM** | `Sources/custom_adapter/AdmobAdapter/Swift/` | `Sources/custom_adapter/AdmobAdapter/Objc/` | SPM `GoogleMobileAds` 13.13.0（Swift 示例）/ CocoaPods `Google-Mobile-Ads-SDK` 13.13.0（ObjC 示例） |
| **AppLovin MAX** | `Sources/custom_adapter/MaxAdapter/Swift/` | `Sources/custom_adapter/MaxAdapter/Objc/` | SPM `AppLovinSDK` 13.7.1（Swift 示例）/ CocoaPods `AppLovinSDK` 13.7.1（ObjC 示例） |
| **TopOn (AnyThink)** | `Sources/custom_adapter/TopOnAdapter/Swift/6.5.x/` | `Sources/custom_adapter/TopOnAdapter/Objc/6.5.x/` | SPM `TPNiOS_SPM` 6.5.94（Swift 示例）/ CocoaPods `TPNiOS` 6.6.20（ObjC 示例） |
| **Unity LevelPlay** | `Sources/custom_adapter/UnityLevelPlayAdapter/Swift/` | `Sources/custom_adapter/UnityLevelPlayAdapter/Objc/` | SPM `LevelPlay-Swift-Package` 9.8.0（Swift 示例）/ CocoaPods `IronSourceSDK` 9.8.0.0（ObjC 示例） |

### 官方 SPM 包（TopOn 及其他聚合平台）

TopOn（AnyThink）现已提供官方 SPM 包：

- **仓库地址**：[https://github.com/topon-packages/TPNiOS_SPM](https://github.com/topon-packages/TPNiOS_SPM)
- **Product**：`TPNiOS`
- **Module**：`AnyThinkSDK`

Swift SPM 示例工程（`RixAdsSDKDemo`）已直接通过 SPM 集成该包，并同时接入 Google AdMob、AppLovin MAX、Unity LevelPlay 的官方 SPM 包。其 Target 还会编译 `Sources/custom_adapter/` 中的 Swift 适配器（AdMob、MAX、TopOn 6.5.x、LevelPlay），并链接可选的 TopOn Smartdigimkt 适配器包 `TPNMediationAdxSmartdigimktAdapter_SPM`（Product `TPNMediationAdxSmartdigimktAdapter`，版本 60587.2.10，解析得到 `SmartdigimktSDK` 6.5.87）。

> **TopOn 版本说明**：目前 TopOn 官方 SPM 仓库的最新 Tag 为 **`6.5.94`**（Swift SPM 示例固定使用该版本），而 CocoaPods 最新版本为 **`6.6.20`**（Objective-C CocoaPods 示例固定使用该版本）。TopOn 官方 SPM 包的发布目前落后于 CocoaPods 版本，因此两个示例工程刻意使用不同的 TopOn 版本。如您的应用需要 TopOn `6.6.20`，请通过 CocoaPods 接入（参考 `RixEnginePodDemo`）；待 TopOn 发布新 Tag 后，SPM 示例即可跟进升级。

具体固定版本可查看 [`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj/project.pbxproj`](Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj/project.pbxproj)（SPM）与 [`Examples/Podfile`](Examples/Podfile)（CocoaPods）。

### 使用步骤

1. 在宿主工程中正常引入对应聚合平台的 SDK（如通过 Pod 引入 `Google-Mobile-Ads-SDK`、`AppLovinSDK`、`TPNiOS` 或 `IronSourceSDK`）。
2. 将对应聚合平台、所需语言（Swift 或 ObjC）的适配器源码文件夹直接拖入宿主 Xcode 工程中参与编译。
3. 在聚合后台或代码中配置自定义事件类名（Custom Event Class Name）即可。

> **注意**：同一聚合平台的 Swift 和 Objective-C 适配器导出的运行时类名完全一致，切勿在同一个 Target 中同时引入双语言版本。

---

## ⚡ 导入与初始化 SDK

Pod / SPM 包名为 `RixEngineAds`，核心 Framework 的模块名为 `AlxAds`。

### Swift

```swift
import AlxAds

// 初始化 SDK
AlxSdk.initializeSDK(token: "YOUR_TOKEN", sid: "YOUR_SID", appId: "YOUR_APP_ID")
```

### Objective-C

```objc
#import <AlxAds/AlxAds-Swift.h>

// 初始化 SDK
[AlxSdk initializeSDKWithToken:@"YOUR_TOKEN" sid:@"YOUR_SID" appId:@"YOUR_APP_ID"];
```

---

## 📱 统一示例工程入口（Unified Workspace）

根据统一多工程管理模式，所有示例工程均已归整到统一入口：**[`Examples/RixEngineDemos.xcworkspace`](Examples/RixEngineDemos.xcworkspace)**。仓库目前维护两个示例工程：

```text
Examples/
├── Podfile                        # 仅用于配置 Objective-C CocoaPods 示例
├── RixEngineDemos.xcworkspace     # 两个示例工程的统一入口
├── SwiftDemo/
│   └── RixSDKSPMDemo/             # Swift SPM 示例 — Scheme `RixAdsSDKDemo`
└── ObjcDemo/
    └── RixSDKPodDemo/             # Objective-C CocoaPods 示例 — Scheme `RixEnginePodDemo`
```

- **`RixAdsSDKDemo`**（`Examples/SwiftDemo/RixSDKSPMDemo/RixAdsSDKDemo.xcodeproj`）——主 Swift 示例工程。使用本地 `RixEngineAds` Swift Package，并通过官方 SPM 包接入 Google AdMob、AppLovin MAX、Unity LevelPlay 与 TopOn（AnyThink，经 `TPNiOS_SPM`）。自定义聚合适配器直接从 `Sources/custom_adapter/` 编译（AdMob、MAX、TopOn 6.5.x、LevelPlay 的 Swift 版本），TopOn 各广告样式页面均已包含并可在此测试。
- **`RixEnginePodDemo`**（`Examples/ObjcDemo/RixSDKPodDemo/RixEnginePodDemo.xcodeproj`）——Objective-C CocoaPods 示例工程。使用 `RixEngineAds` Pod 与完整的聚合适配器，包含 TopOn（`TPNiOS` 6.6.20 与 `TPNMediationAdxSmartdigimktAdapter` 6.5.87.2.1）。

> **说明**：`Examples/Podfile` 现在仅配置 Objective-C Pod 示例（`RixEnginePodDemo`）；工作区 `RixEngineDemos.xcworkspace` 为两个示例工程的统一入口。

### 运行与测试步骤

1. 仅运行 Objective-C CocoaPods 示例（`RixEnginePodDemo`）时才需要执行 `pod install`；如果只构建 Swift SPM 示例（`RixAdsSDKDemo`），可跳过此步骤，Xcode 会自动解析其 Swift 包依赖：
   ```shell
   cd Examples
   pod install
   ```
2. 双击打开统一工作区：
   ```shell
   open RixEngineDemos.xcworkspace
   ```
3. 在 Xcode 顶部的 Scheme 选择器中选择两个 Scheme 之一：
   - **`RixAdsSDKDemo`**：主 Swift 示例 —— 本地 Swift Package（`RixEngineAds`）+ 官方 SPM 聚合包（Google AdMob 13.13.0、AppLovin MAX 13.7.1、Unity LevelPlay 9.8.0、TopOn 6.5.94），并编译 `Sources/custom_adapter/` 中的 Swift 自定义适配器。
   - **`RixEnginePodDemo`**：Objective-C CocoaPods 示例 —— `RixEngineAds` Pod + 完整聚合适配器，包含 TopOn（`TPNiOS` 6.6.20）。

---

## 🛠️ 常见问题

### 编译报错 `Multiple commands produce AlxAds.framework`
工程中既手动嵌入了 `AlxAds.xcframework`，又通过 CocoaPods/SPM 集成了一份。请确保仅保留一种集成方式。

### Git 克隆报错 `Error in the HTTP2 framing layer`
为本次安装强制使用 HTTP/1.1：
```shell
pod cache clean RixEngineAds --all
GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=http.version GIT_CONFIG_VALUE_0=HTTP/1.1 pod install --repo-update
```

---

## 💬 技术支持

如有任何集成与使用疑问，请联系 [rix-sdk@rixengine.com](mailto:rix-sdk@rixengine.com)。

---

## 📄 开源协议

本项目基于 [MIT License](LICENSE) 开源。

如果 RixEngine SDK 对您有帮助，欢迎 Star ⭐ 支持我们。
