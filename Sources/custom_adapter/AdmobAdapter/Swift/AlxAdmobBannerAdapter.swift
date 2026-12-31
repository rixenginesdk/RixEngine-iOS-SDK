//
//  AlxAdmobBannerAdapter.swift
//
import Foundation
import GoogleMobileAds
import AlxAds

@objcMembers
@objc(AlxAdmobBannerAdapter)
public class AlxAdmobBannerAdapter: AlxAdmobBaseAdapter, MediationBannerAd {
    
    private static let TAG = "AlxAdmobBannerAdapter"
    
    // MARK: - Banner Ad
    // Banner 广告
    private var bannerAd:AlxBannerAdView? = nil
    // 广告事件代理，用于将广告渲染事件转发给 Google Mobile Ads SDK
    // The ad event delegate to forward ad rendering events to the Google Mobile Ads SDK.
    private var delegate:MediationBannerAdEventDelegate? = nil
    // 广告加载完成后调用的回调
    // Completion handler called after ad load
    private var completionHandler: GADMediationBannerLoadCompletionHandler? = nil
    
    public func loadBanner(for adConfiguration: MediationBannerAdConfiguration, completionHandler: @escaping GADMediationBannerLoadCompletionHandler) {
        print("\(AlxAdmobBannerAdapter.TAG): loadBanner")
        guard let params = AlxAdmobBaseAdapter.parseAdparameter(for: adConfiguration.credentials) else {
            let errorStr="The parameter field is not found in the adConfiguration object"
            print("\(AlxAdmobBannerAdapter.TAG): config params is empty")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        if !AlxAdmobBaseAdapter.isInitialized {
            AlxAdmobBaseAdapter.initSdk(for: params)
        }
        
        guard let adId = params["unitid"] as? String,!adId.isEmpty else{
            let errorStr="unitid is empty in the parameter configuration"
            print("\(AlxAdmobBannerAdapter.TAG): error: \(errorStr)")
            self.delegate=completionHandler(nil,self.error(code: -100,msg: errorStr))
            return
        }
        
        print("\(AlxAdmobBannerAdapter.TAG): loadBanner unitid=\(adId)")
        self.completionHandler = completionHandler
        
        // 开始加载广告
        // Load ad
        let adSize = CGSize(width: adConfiguration.adSize.size.width, height: adConfiguration.adSize.size.height)
        self.bannerAd=AlxBannerAdView(frame: CGRect(origin: .zero, size: adSize))
        self.bannerAd?.delegate = self
        self.bannerAd?.refreshInterval = 0
        self.bannerAd?.rootViewController=adConfiguration.topViewController
        self.bannerAd?.loadAd(adUnitId: adId)
    }
    
    
    public var view: UIView {
        return bannerAd ?? UIView()
    }
}

extension AlxAdmobBannerAdapter:AlxBannerViewAdDelegate {
    
    
    public func bannerViewAdLoad(_ bannerView: AlxBannerAdView) {
        print("\(AlxAdmobBannerAdapter.TAG): bannerViewAdLoad")
        if let handler=self.completionHandler{
            self.delegate=handler(self,nil)
        }
    }
    
    public func bannerViewAdFailToLoad(_ bannerView: AlxBannerAdView, didFailWithError error: Error){
        print("\(AlxAdmobBannerAdapter.TAG): bannerViewAdFailToLoad: \(error.localizedDescription)")
        if let handler=self.completionHandler{
            self.delegate=handler(self,error)
        }
    }
    
    public func bannerViewAdImpression(_ bannerView: AlxBannerAdView) {
        print("\(AlxAdmobBannerAdapter.TAG): bannerViewAdImpression")
        self.delegate?.reportImpression()
    }
    
    public func bannerViewAdClick(_ bannerView: AlxBannerAdView) {
        print("\(AlxAdmobBannerAdapter.TAG): bannerViewAdClick")
        self.delegate?.reportClick()
    }
    
    public func bannerViewAdClose(_ bannerView: AlxBannerAdView) {
        print("\(AlxAdmobBannerAdapter.TAG): bannerViewAdClose")
        self.delegate?.didDismissFullScreenView()
    }
    
    
}
