//
//  AlxTopOnInitAdapter.h
//  AlxAdsOCDemo
//

#import <Foundation/Foundation.h>
#import "AlxTopOnAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

/// AlxAds TopOn 初始化适配器，负责 Alx SDK 的初始化和版本信息提供
/// AlxAds TopOn initialization adapter, responsible for initializing the Alx SDK and providing version info.
@interface AlxTopOnInitAdapter : ATBaseInitAdapter

- (void)setTopOnSDKInfo;

@end

NS_ASSUME_NONNULL_END
