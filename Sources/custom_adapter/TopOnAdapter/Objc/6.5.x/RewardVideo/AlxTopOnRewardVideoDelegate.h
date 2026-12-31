//
//  AlxTopOnRewardVideoDelegate.h
//  AlxAdsOCDemo
//

#import <Foundation/Foundation.h>
#import "AlxTopOnAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface AlxTopOnRewardVideoDelegate : NSObject <AlxRewardVideoAdDelegate>

@property (nonatomic, strong, nullable) ATRewardedAdStatusBridge *adStatusBridge;
@property (nonatomic, weak, nullable) AlxRewardVideoAd *rewardedAd;  // 保存广告对象引用
@property (nonatomic, copy, nullable) BOOL (^onAdLoaded)(id<AlxAdDelegate> ad);

@end

NS_ASSUME_NONNULL_END
