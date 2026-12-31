//
//  AlxAdmobRewardVideoAdapter.swift
//

import Foundation
import GoogleMobileAds
import AlxAds

@objcMembers
@objc(AlxAdmobRewardVideoAdapter)
public class AlxAdmobRewardVideoAdapter: AlxAdmobBaseAdapter, MediationRewardedAd {
    
    private static let TAG = "AlxAdmobRewardVideoAdapter"
    
    private var rewardedAd: AlxRewardVideoAd? = nil
    private var delegate: MediationRewardedAdEventDelegate? = nil
    private var completionHandler: GADMediationRewardedLoadCompletionHandler? = nil
   
    public func loadRewardedAd(for adConfiguration: MediationRewardedAdConfiguration, completionHandler: @escaping GADMediationRewardedLoadCompletionHandler) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): loadRewardedAd")
        guard let params = AlxAdmobBaseAdapter.parseAdparameter(for: adConfiguration.credentials) else {
            let errorStr="The parameter field is not found in the adConfiguration object"
            print("\(AlxAdmobRewardVideoAdapter.TAG): config params is empty")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        if !AlxAdmobBaseAdapter.isInitialized {
            AlxAdmobBaseAdapter.initSdk(for: params)
        }
        
        guard let adId = params["unitid"] as? String,!adId.isEmpty else{
            let errorStr="unitid is empty in the parameter configuration"
            print("\(AlxAdmobRewardVideoAdapter.TAG): error: \(errorStr)")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        print("\(AlxAdmobRewardVideoAdapter.TAG): loadRewardedAd unitid=\(adId)")
        self.completionHandler = completionHandler
        
        // 开始加载广告
        // Load ad
        self.rewardedAd = AlxRewardVideoAd()
        self.rewardedAd?.delegate = self
        self.rewardedAd?.loadAd(adUnitId: adId)
    }
    
    public func present(from viewController: UIViewController) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): present")
        DispatchQueue.main.async {
            if let rewardedAd = self.rewardedAd, rewardedAd.isReady() {
                rewardedAd.showAd(present: viewController)
            }
        }
    }
    
}

extension AlxAdmobRewardVideoAdapter:AlxRewardVideoAdDelegate{
    
    public func rewardVideoAdLoad(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdLoad")
        if let handler=self.completionHandler{
            self.delegate=handler(self,nil)
        }
    }
    
    public func rewardVideoAdFailToLoad(_ ad: AlxRewardVideoAd, didFailWithError error: Error) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdLoad")
        if let handler=self.completionHandler{
            self.delegate=handler(nil,error)
        }
    }
    
    public func rewardVideoAdImpression(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdImpression")
        self.delegate?.willPresentFullScreenView()
        self.delegate?.reportImpression()
    }
    
    public func rewardVideoAdClick(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdClick")
        self.delegate?.reportClick()
    }
    
    public func rewardVideoAdClose(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdClose")
        self.delegate?.didDismissFullScreenView()
    }
    
    public func rewardVideoAdPlayStart(_ ad:AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdPlayStart")
        self.delegate?.didStartVideo()
    }
    
    public func rewardVideoAdPlayEnd(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdPlayEnd")
        self.delegate?.didEndVideo()
    }
    
    public func rewardVideoAdReward(_ ad: AlxRewardVideoAd) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdReward")
        self.delegate?.didRewardUser()
    }
    
    public func rewardVideoAdPlayFail(_ ad: AlxRewardVideoAd, didFailWithError error: Error) {
        print("\(AlxAdmobRewardVideoAdapter.TAG): rewardVideoAdPlayFail")
    }
    
}
