//
//  AlxTopOnNativeDelegate.h
//  AlxAdsOCDemo
//

#import <Foundation/Foundation.h>
#import "AlxTopOnAdapterCommonHeader.h"

@class AlxTopOnNativeEvent;

NS_ASSUME_NONNULL_BEGIN

@interface AlxTopOnNativeDelegate : NSObject <AlxNativeAdLoaderDelegate, AlxNativeAdDelegate>

@property (nonatomic, strong, nullable) ATNativeAdStatusBridge *adStatusBridge;
@property (nonatomic, weak, nullable) AlxTopOnNativeEvent *nativeEvent;  // 用于传递给 TopOn SDK
@property (nonatomic, copy, nullable) BOOL (^onAdLoaded)(id<AlxAdDelegate> ad);

@end

NS_ASSUME_NONNULL_END
