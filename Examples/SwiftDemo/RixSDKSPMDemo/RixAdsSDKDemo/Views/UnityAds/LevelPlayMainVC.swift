//
//  LevelPlayMainVC.swift
//  RixAdsSDKDemo
//

import UIKit
import IronSource

class LevelPlayMainVC: BasicMenuViewController {

    override var menuSections: [MenuSection] {
        [
            MenuSection(items: [
                MenuItem(
                    title: NSLocalizedString("banner_ad", comment: ""),
                    description: NSLocalizedString("desc_banner_ad", comment: ""),
                    makeViewController: { LevelPlayBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("rewardVideo_ad", comment: ""),
                    description: NSLocalizedString("desc_reward_video_ad", comment: ""),
                    makeViewController: { LevelPlayRewardVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_ad", comment: ""),
                    description: NSLocalizedString("desc_interstitial_ad", comment: ""),
                    makeViewController: { LevelPlayInterstitialVC() }
                )
            ])
        ]
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = NSLocalizedString("levelPlay_ad", comment: "")
    }

    override func setupSDK() {
        let initRequest = LPMInitRequestBuilder(appKey: AdsConfig.LevelPlay_App_Key).build()
        LevelPlay.initWith(initRequest) { _, error in
            if let error {
                NSLog("LevelPlayMainVC: initSDK failed: %@", error.localizedDescription)
            } else {
                NSLog("LevelPlayMainVC: initSDK success")
            }
        }
    }
}
