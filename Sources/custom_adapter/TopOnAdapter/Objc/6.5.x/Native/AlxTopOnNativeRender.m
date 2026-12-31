//
//  AlxTopOnNativeRender.m
//  AlxAdsOCDemo
//

#import "AlxTopOnNativeRender.h"
#import "AlxTopOnNativeObject.h"
#import <AlxAds/AlxAds.h>

static NSString *const TAG = @"AlxTopOnNativeRender";

@interface AlxTopOnNativeRender ()
@property (nonatomic, strong) AlxTopOnNativeObject *nativeObject;
@end

@implementation AlxTopOnNativeRender

- (instancetype)initWithConfiguraton:(ATNativeADConfiguration *)configuration adView:(ATNativeADView *)adView {
    self = [super initWithConfiguraton:configuration adView:adView];
    return self;
}

- (void)renderOffer:(ATAdOfferCacheModel *)offer {
    [super renderOffer:offer];
    NSLog(@"%@: renderOffer", TAG);
    
    // ⚠️ 注意：TopOn SDK 传的 customObject 就是我们的 AlxTopOnNativeObject
    if ([offer.customObject isKindOfClass:[AlxTopOnNativeObject class]]) {
        self.nativeObject = (AlxTopOnNativeObject *)offer.customObject;
        NSLog(@"%@: renderOffer: nativeObject found", TAG);
    } else {
        NSLog(@"%@: renderOffer: customObject is not AlxTopOnNativeObject", TAG);
    }
}

- (UIView *)getNetWorkMediaView {
    NSLog(@"%@: getNetWorkMediaView", TAG);
    
    // ⚠️ 直接使用 nativeObject 的 mediaView 属性，避免重复创建
    if (self.nativeObject && self.nativeObject.mediaView) {
        NSLog(@"%@: getNetWorkMediaView: using mediaView from nativeObject", TAG);
        UIView *mediaView = self.nativeObject.mediaView;
        mediaView.frame = self.configuration.mediaViewFrame;
        return mediaView;
    }
    
    NSLog(@"%@: getNetWorkMediaView: no media view available", TAG);
    return [[UIView alloc] init];
}

- (ATNativeAdRenderType)getCurrentNativeAdRenderType {
    NSLog(@"%@: getCurrentNativeAdRenderType", TAG);
    return ATNativeAdRenderSelfRender;
}

- (void)dealloc {
    NSLog(@"%@: dealloc", TAG);
    // AlxTopOnNativeObject 的 dealloc 会自动清理
}

@end
