//
//  AlxAdmobInterstitialAdapter.swift
//
import Foundation
import GoogleMobileAds
import AlxAds

@objcMembers
@objc(AlxAdmobInterstitialAdapter)
public class AlxAdmobInterstitialAdapter: AlxAdmobBaseAdapter, MediationInterstitialAd {
    
    private static let TAG = "AlxAdmobInterstitialAdapter"
    
    private var interstitialAd: AlxInterstitialAd? = nil
    private var delegate: MediationInterstitialAdEventDelegate? = nil
    private var completionHandler: GADMediationInterstitialLoadCompletionHandler? = nil
    
    public func loadInterstitial(for adConfiguration: MediationInterstitialAdConfiguration, completionHandler: @escaping GADMediationInterstitialLoadCompletionHandler) {
        print("\(AlxAdmobInterstitialAdapter.TAG): loadInterstitial")
        guard let params = AlxAdmobBaseAdapter.parseAdparameter(for: adConfiguration.credentials) else {
            let errorStr="The parameter field is not found in the adConfiguration object"
            print("\(AlxAdmobInterstitialAdapter.TAG): config params is empty")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        if !AlxAdmobBaseAdapter.isInitialized {
            AlxAdmobBaseAdapter.initSdk(for: params)
        }
        
        guard let adId = params["unitid"] as? String,!adId.isEmpty else{
            let errorStr="unitid is empty in the parameter configuration"
            print("\(AlxAdmobInterstitialAdapter.TAG): error: \(errorStr)")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        print("\(AlxAdmobInterstitialAdapter.TAG): loadInterstitial unitid=\(adId)")
        self.completionHandler = completionHandler
        
        // 开始加载广告
        // Load ad
        self.interstitialAd = AlxInterstitialAd()
        self.interstitialAd?.delegate = self
        self.interstitialAd?.loadAd(adUnitId: adId)
    }
    
    public func present(from viewController: UIViewController) {
        print("\(AlxAdmobInterstitialAdapter.TAG): present")
        
        if let interstitialAd = self.interstitialAd,interstitialAd.isReady(){
            interstitialAd.showAd(present: viewController)
        }
    }
    
}

extension AlxAdmobInterstitialAdapter:AlxInterstitialAdDelegate {
    
    
    public func interstitialAdLoad(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdLoad")
        if let handler=self.completionHandler{
            self.delegate=handler(self,nil)
        }
    }
    
    public func interstitialAdFailToLoad(_ ad: AlxInterstitialAd, didFailWithError error: Error) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdFailToLoad : \(error.localizedDescription)")
        if let handler=self.completionHandler{
            self.delegate=handler(nil,error)
        }
    }
    
    public func interstitialAdImpression(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdImpression")
        self.delegate?.willPresentFullScreenView()
        self.delegate?.reportImpression()
    }
    
    public func interstitialAdClick(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdClick")
        self.delegate?.reportClick()
    }
    
    public func interstitialAdClose(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdClose")
        self.delegate?.didDismissFullScreenView()
    }
    
    public func interstitialAdRenderFail(_ ad: AlxInterstitialAd, didFailWithError error: Error) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdRenderFail")
    }
    
    public func interstitialAdVideoStart(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdVideoStart")
    }
    
    public func interstitialAdVideoEnd(_ ad: AlxInterstitialAd) {
        print("\(AlxAdmobInterstitialAdapter.TAG): interstitialAdVideoEnd")
    }
    
}
