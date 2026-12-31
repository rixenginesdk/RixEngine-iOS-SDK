//
//  AlxBannerViewDelegate.swift
//  AlxAds
//
//  Created by liu weile on 2025/4/14.
//

import Foundation
import UIKit

@objc public protocol AlxBannerViewAdDelegate: NSObjectProtocol {
    
    @objc func bannerViewAdLoad(_ bannerView: AlxBannerAdView)
    
    @objc func bannerViewAdFailToLoad(_ bannerView: AlxBannerAdView, didFailWithError error: Error)
    
    @objc optional func bannerViewAdImpression(_ bannerView: AlxBannerAdView)
    
    @objc optional func bannerViewAdClick(_ bannerView: AlxBannerAdView)

    /// 点击被合规拦截（如无真实用户触摸、短时间去重）时回调，仅用于测试/排查，不代表广告点击上报。
    @objc optional func bannerViewAdClickIgnored(_ bannerView: AlxBannerAdView, url: URL, source: String, reason: String)
    
    @objc optional func bannerViewAdClose(_ bannerView: AlxBannerAdView)
    
}
