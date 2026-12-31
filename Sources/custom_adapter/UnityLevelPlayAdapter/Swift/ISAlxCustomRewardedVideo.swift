//
//  ISAlxCustomRewardedVideo.swift
//  AlxAdsDemo
//
//  LevelPlay RewardedVideo 广告适配器
//  文档参考: https://docs.unity.com/zh-cn/grow/levelplay/sdk/ios/build-custom-adapter
//

import Foundation
import UIKit
import IronSource
import AlxAds

@objc(ISAlxCustomRewardedVideo)
public class ISAlxCustomRewardedVideo: ISBaseRewardedVideo {

    private static let TAG = "ISAlxCustomRewardedVideo"

    private var rewardedAd: AlxRewardVideoAd?
    private weak var adDelegate: ISRewardedVideoAdDelegate?

    // MARK: - ISBaseRewardedVideo

    public override func loadAd(with adData: ISAdData, delegate: ISRewardedVideoAdDelegate) {
        print("\(Self.TAG): loadAd")
        self.adDelegate = delegate
        ISAlxCustomAdapter.initSdk(with: adData)

        guard let unitId = adData.configuration["unitid"] as? String, !unitId.isEmpty else {
            let msg = "unitid is empty"
            print("\(Self.TAG): error: \(msg)")
            (delegate as? ISAlxAdapterFailureReporter)?.adDidFailToLoad(
                withErrorType: 2,
                errorCode: ISAdapterErrors.missingParams.rawValue,
                errorMessage: msg)
            return
        }

        print("\(Self.TAG): loadAd unitid=\(unitId)")
        let ad = AlxRewardVideoAd()
        ad.delegate = self
        self.rewardedAd = ad
        ad.loadAd(adUnitId: unitId)
    }

    public override func isAdAvailable(with adData: ISAdData) -> Bool {
        let ready = rewardedAd?.isReady() ?? false
        print("\(Self.TAG): isAdAvailable = \(ready ? "YES" : "NO")")
        return ready
    }

    public override func showAd(with viewController: UIViewController, adData: ISAdData, delegate: ISRewardedVideoAdDelegate) {
        print("\(Self.TAG): showAd")
        self.adDelegate = delegate

        guard isAdAvailable(with: adData) else {
            let msg = "ad is not ready"
            print("\(Self.TAG): error: \(msg)")
            (delegate as? ISAlxAdapterFailureReporter)?.adDidFailToShow(withErrorCode: 1000, errorMessage: msg)
            return
        }

        DispatchQueue.main.async { [weak self] in
            self?.rewardedAd?.showAd(present: viewController)
        }
    }
}

// MARK: - AlxRewardVideoAdDelegate

extension ISAlxCustomRewardedVideo: AlxRewardVideoAdDelegate {

    public func rewardVideoAdLoad(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdLoad")
        adDelegate?.adDidLoad()
    }

    public func rewardVideoAdFailToLoad(_ ad: AlxRewardVideoAd, didFailWithError error: Error) {
        print("\(Self.TAG): rewardVideoAdFailToLoad: \(error.localizedDescription)")
        (adDelegate as? ISAlxAdapterFailureReporter)?.adDidFailToLoad(
            withErrorType: 2,
            errorCode: (error as NSError).code,
            errorMessage: error.localizedDescription)
    }

    public func rewardVideoAdImpression(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdImpression")
        adDelegate?.adDidOpen()
        adDelegate?.adDidBecomeVisible()
    }

    public func rewardVideoAdClick(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdClick")
        adDelegate?.adDidClick()
    }

    public func rewardVideoAdClose(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdClose")
        adDelegate?.adDidClose()
        rewardedAd = nil
    }

    public func rewardVideoAdPlayStart(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdPlayStart")
        adDelegate?.adDidStart()
    }

    public func rewardVideoAdPlayEnd(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdPlayEnd")
        adDelegate?.adDidEnd()
    }

    public func rewardVideoAdReward(_ ad: AlxRewardVideoAd) {
        print("\(Self.TAG): rewardVideoAdReward")
        adDelegate?.adRewarded()
    }

    public func rewardVideoAdPlayFail(_ ad: AlxRewardVideoAd, didFailWithError error: Error) {
        print("\(Self.TAG): rewardVideoAdPlayFail: \(error.localizedDescription)")
        (adDelegate as? ISAlxAdapterFailureReporter)?.adDidFailToShow(
            withErrorCode: 1000,
            errorMessage: error.localizedDescription)
    }
}
