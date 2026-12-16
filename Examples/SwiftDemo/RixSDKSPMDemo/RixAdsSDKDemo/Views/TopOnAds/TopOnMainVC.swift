//
//  TopOnMainVC.swift
//  RixAdsSDKDemo
//

import UIKit
import AnyThinkSDK

class TopOnMainVC: BasicMenuViewController {

    private let descriptions = [
        "Flexible formats at the top, middle or bottom of your app.",
        "Users engage with a video ad in exchange for in-app rewards.",
        "Full-screen ads at natural breaks or transition points.",
        "Native template rendering with prebuilt layouts.",
        "Custom native rendering with full UI control."
    ]

    override var menuSections: [MenuSection] {
        [
            MenuSection(items: [
                MenuItem(
                    title: NSLocalizedString("banner_ad", comment: ""),
                    description: descriptions[0],
                    makeViewController: { TopOnBannerVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("rewardVideo_ad", comment: ""),
                    description: descriptions[1],
                    makeViewController: { TopOnRewardVideoVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("interstitial_ad", comment: ""),
                    description: descriptions[2],
                    makeViewController: { TopOnInterstitialVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("native_ad_template", comment: ""),
                    description: descriptions[3],
                    makeViewController: { TopOnNativeVC() }
                ),
                MenuItem(
                    title: NSLocalizedString("native_ad_self_render", comment: ""),
                    description: descriptions[4],
                    makeViewController: { TopOnNativeSelfRenderVC() }
                )
            ])
        ]
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = NSLocalizedString("topOn_ad", comment: "")
    }

    override func setupSDK() {
        ATAPI.setLogEnabled(true)
        ATAPI.integrationChecking()

        do {
            let result: () = try ATAPI.sharedInstance().start(
                withAppID: AdsConfig.TopOn_App_Id,
                appKey: AdsConfig.TopOn_App_Key
            )
            print("TopOn SDK init status:\(result)")
        } catch {
            print("TopOn sdk init error:\(error.localizedDescription)")
        }
    }
}
