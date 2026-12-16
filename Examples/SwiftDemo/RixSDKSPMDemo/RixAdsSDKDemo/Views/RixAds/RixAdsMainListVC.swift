//
//  RixAdsMainListVC.swift
//  RixAdsSDKDemo
//
//  Created by YXk on 2026/8/30.
//

import UIKit

class RixAdsMainListVC: BasicMenuViewController {

    override var menuSections: [MenuSection] {
        [
            MenuSection(items: [
                MenuItem(
                    title: NSLocalizedString("banner_ad", comment: ""),
                    description: NSLocalizedString("desc_alx_banner_ad", comment: ""),
                    makeViewController: { RixBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("banner_ad_xib", comment: ""),
                    description: NSLocalizedString("desc_banner_ad_xib", comment: ""),
                    makeViewController: { RixBannerXibVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("rewardVideo_ad", comment: ""),
                    description: NSLocalizedString("desc_reward_video_ad", comment: ""),
                    makeViewController: { RixRewardVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_video_ad", comment: ""),
                    description: NSLocalizedString("desc_alx_interstitial_video_ad", comment: ""),
                    makeViewController: { RixInterstitialVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_banner_ad", comment: ""),
                    description: NSLocalizedString("desc_interstitial_banner_ad", comment: ""),
                    makeViewController: { RixInterstitialBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("native_ad", comment: ""),
                    description: NSLocalizedString("desc_alx_native_ad", comment: ""),
                    makeViewController: { RixNativeVC() }
                )
            ])
        ]
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = NSLocalizedString("alx_ad", comment: "")
    }
}
