//
//  AdmobMainVC.swift
//  RixAdsSDKDemo
//

import UIKit
import GoogleMobileAds

class AdmobMainVC: BasicMenuViewController {

    override var menuSections: [MenuSection] {
        [
            MenuSection(items: [
                MenuItem(
                    title: NSLocalizedString("banner_ad", comment: ""),
                    description: NSLocalizedString("desc_banner_ad", comment: ""),
                    makeViewController: { AdmobBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("rewardVideo_ad", comment: ""),
                    description: NSLocalizedString("desc_reward_video_ad", comment: ""),
                    makeViewController: { AdmobRewardVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_ad", comment: ""),
                    description: NSLocalizedString("desc_interstitial_ad", comment: ""),
                    makeViewController: { AdmobInterstitialVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("native_ad", comment: ""),
                    description: NSLocalizedString("desc_native_ad", comment: ""),
                    makeViewController: { AdmobNativeVC() }
                )
            ])
        ]
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = NSLocalizedString("admob_ad", comment: "")
    }

    override func setupSDK() {
        MobileAds.shared.start { status in
            for (key, adapterStatus) in status.adapterStatusesByClassName {
                NSLog("Adapter Name: %@, Description: %@, Latency: %f",
                      key, adapterStatus.description, adapterStatus.latency)
            }
        }
    }
}
