//
//  AlxTopOnInterstitialDelegate.h
//  AlxAdsOCDemo
//

#import <Foundation/Foundation.h>
#import "AlxTopOnAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface AlxTopOnInterstitialDelegate : NSObject <AlxInterstitialAdDelegate>

@property (nonatomic, strong, nullable) ATInterstitialAdStatusBridge *adStatusBridge;
@property (nonatomic, weak, nullable) AlxInterstitialAd *interstitialAd;  // 保存广告对象引用
@property (nonatomic, copy, nullable) BOOL (^onAdLoaded)(id<AlxAdDelegate> ad);

@end

NS_ASSUME_NONNULL_END
