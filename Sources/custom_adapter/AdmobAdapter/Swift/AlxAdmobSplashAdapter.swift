//
//  AlxAdmobSplashAdapter.swift
//  AlxAdsDemo
//

import Foundation
import UIKit
import GoogleMobileAds
import AlxAds

@objcMembers
@objc(AlxAdmobSplashAdapter)
public class AlxAdmobSplashAdapter: AlxAdmobBaseAdapter, MediationAppOpenAd {
    
    private static let TAG = "AlxAdmobSplashAdapter"
    
    private var splashAd: AlxSplashAd? = nil
    private var delegate: MediationAppOpenAdEventDelegate? = nil
    private var completionHandler: GADMediationAppOpenLoadCompletionHandler? = nil
    
    public func loadAppOpenAd(for adConfiguration: MediationAppOpenAdConfiguration, completionHandler: @escaping GADMediationAppOpenLoadCompletionHandler) {
        print("\(AlxAdmobSplashAdapter.TAG): loadAppOpenAd")
        guard let params = AlxAdmobBaseAdapter.parseAdparameter(for: adConfiguration.credentials) else {
            let errorStr = "The parameter field is not found in the adConfiguration object"
            print("\(AlxAdmobSplashAdapter.TAG): config params is empty")
            self.delegate = completionHandler(nil, self.error(code: -100, msg: errorStr))
            return
        }
        
        if !AlxAdmobBaseAdapter.isInitialized {
            AlxAdmobBaseAdapter.initSdk(for: params)
        }
        
        guard let adId = params["unitid"] as? String, !adId.isEmpty else {
            let errorStr = "unitid is empty in the parameter configuration"
            print("\(AlxAdmobSplashAdapter.TAG): error: \(errorStr)")
            self.delegate = completionHandler(nil, self.error(code: -100, msg: errorStr))
            return
        }
        
        print("\(AlxAdmobSplashAdapter.TAG): loadAppOpenAd unitid=\(adId)")
        self.completionHandler = completionHandler
        
        // autoCloseOnFinish 配置（默认 false）
        var autoClose: Bool = false
        if let v = params["autoCloseOnFinish"] as? Bool {
            autoClose = v
        } else if let v = params["auto_close"] as? Bool {
            autoClose = v
        } else if let v = params["is_auto_close"] as? Bool {
            autoClose = v
        }
        
        // 开始加载广告
        // Load ad
        self.splashAd = AlxSplashAd()
        self.splashAd?.delegate = self
        self.splashAd?.autoCloseOnFinish = autoClose
        
        self.splashAd?.loadAd(adUnitId: adId)
    }
    
    public func present(from viewController: UIViewController) {
        print("\(AlxAdmobSplashAdapter.TAG): present")
        
        if let splashAd = self.splashAd, splashAd.isReady() {
            splashAd.showAd(present: viewController)
        } else {
            let errorStr = "Splash ad is not ready to present"
            print("\(AlxAdmobSplashAdapter.TAG): error: \(errorStr)")
            self.delegate?.didFailToPresentWithError(self.error(code: -101, msg: errorStr))
        }
    }
}

// MARK: - AlxSplashAdDelegate
extension AlxAdmobSplashAdapter: AlxSplashAdDelegate {
    
    public func splashAdDidLoad(_ ad: AlxSplashAd) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdDidLoad")
        if let handler = self.completionHandler {
            self.delegate = handler(self, nil)
        }
    }
    
    public func splashAdDidFailToLoad(_ ad: AlxSplashAd, didFailWithError error: Error) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdDidFailToLoad: \(error.localizedDescription)")
        if let handler = self.completionHandler {
            self.delegate = handler(nil, error)
        }
    }
    
    public func splashAdDidShow(_ ad: AlxSplashAd) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdDidShow")
        self.delegate?.willPresentFullScreenView()
        self.delegate?.reportImpression()
    }
    
    public func splashAdDidClick(_ ad: AlxSplashAd) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdDidClick")
        self.delegate?.reportClick()
    }
    
    public func splashAdDidClose(_ ad: AlxSplashAd) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdDidClose")
        self.delegate?.didDismissFullScreenView()
    }
    
    public func splashAdRenderDidFail(_ ad: AlxSplashAd, didFailWithError error: Error) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdRenderDidFail: \(error.localizedDescription)")
        self.delegate?.didFailToPresentWithError(error)
    }
    
    public func splashAdCountdown(_ ad: AlxSplashAd, countdown: Int) {
        print("\(AlxAdmobSplashAdapter.TAG): splashAdCountdown: \(countdown)")
    }
}
