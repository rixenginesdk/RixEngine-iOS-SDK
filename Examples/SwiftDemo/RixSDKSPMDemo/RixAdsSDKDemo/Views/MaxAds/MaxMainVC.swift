//
//  MaxMainVC.swift
//  RixAdsSDKDemo
//

import UIKit
import AppLovinSDK

class MaxMainVC: BasicMenuViewController {

    override var menuSections: [MenuSection] {
        [
            MenuSection(items: [
                MenuItem(
                    title: NSLocalizedString("banner_ad", comment: ""),
                    description: NSLocalizedString("desc_banner_ad", comment: ""),
                    makeViewController: { MaxBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("rewardVideo_ad", comment: ""),
                    description: NSLocalizedString("desc_reward_video_ad", comment: ""),
                    makeViewController: { MaxRewardVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_ad", comment: ""),
                    description: NSLocalizedString("desc_interstitial_ad", comment: ""),
                    makeViewController: { MaxInterstitialVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("native_ad", comment: ""),
                    description: NSLocalizedString("desc_native_ad", comment: ""),
                    makeViewController: { MaxNativeVC() }
                )
            ])
        ]
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = NSLocalizedString("max_ad", comment: "")
    }

    override func setupSDK() {
        let initConfig = ALSdkInitializationConfiguration(sdkKey: AdsConfig.Max_App_Key) { builder in
            builder.mediationProvider = ALMediationProviderMAX
        }

        let settings = ALSdk.shared().settings
        settings.setExtraParameterForKey("uid2_token", value: "liuweileliuweile")

        ALPrivacySettings.setDoNotSell(false)
        ALPrivacySettings.setHasUserConsent(true)

        ALSdk.shared().initialize(with: initConfig) { _ in }
    }
}
