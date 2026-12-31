//
//  AlxTopOnNativeAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnNativeAdapter.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnNativeDelegate.h"
#import "AlxTopOnNativeEvent.h"
#import "AlxTopOnNativeObject.h"
#import "AlxTopOnNativeRender.h"

static NSString *const TAG = @"AlxTopOnNativeAdapter";

@interface AlxTopOnNativeAdapter ()
// 原生广告加载器 / Native ad loader
@property (nonatomic, strong, nullable) AlxNativeAdLoader *nativeAdLoader;
// 原生广告对象 / Native ad object
@property (nonatomic, strong, nullable) AlxNativeAd *nativeAd;
// 广告事件代理 / Ad event delegate
@property (nonatomic, strong) AlxTopOnNativeDelegate *nativeDelegate;
// 用于传递给 TopOn SDK 的事件对象 / Event object to pass to TopOn SDK
@property (nonatomic, strong) AlxTopOnNativeEvent *nativeEvent;
@end

@implementation AlxTopOnNativeAdapter

#pragma mark - 懒加载 / Lazy Load

- (AlxTopOnNativeDelegate *)getNativeDelegate {
    if (_nativeDelegate == nil) {
        _nativeDelegate = [[AlxTopOnNativeDelegate alloc] init];
    }
    _nativeDelegate.adStatusBridge = self.adStatusBridge;
    return _nativeDelegate;
}

- (AlxTopOnNativeEvent *)nativeEvent {
    if (_nativeEvent == nil) {
        // 创建一个 Event 对象用于传递给 TopOn SDK
        // Create an Event object to pass to the TopOn SDK
        _nativeEvent = [[AlxTopOnNativeEvent alloc] initWithInfo:@{} localInfo:@{}];
    }
    return _nativeEvent;
}

#pragma mark - 广告加载 / Ad Load

- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    NSLog(@"%@: loadAD(with:)", TAG);
    NSLog(@"%@: loadAD: isMainThread=%@", TAG, [NSThread isMainThread] ? @"YES" : @"NO");
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.nativeDelegate = [[AlxTopOnNativeDelegate alloc] init];
        self.nativeDelegate.adStatusBridge = self.adStatusBridge;
        self.nativeAd = nil;
        AlxTopOnBindBiddingAdBlock bindBiddingAd = [self beginBiddingRequestWithArgument:argument];
        __weak typeof(self) weakSelf = self;
        self.nativeDelegate.onAdLoaded = ^BOOL(id<AlxAdDelegate> ad) {
            if (!bindBiddingAd(ad)) {
                return NO;
            }
            weakSelf.nativeAd = [(NSObject *)ad isKindOfClass:[AlxNativeAd class]] ? (AlxNativeAd *)ad : nil;
            return YES;
        };
        
        NSString *unitId = [AlxTopOnBaseManager parseUnitIDFromServerInfo:argument.serverContentDic];
        if (!unitId || unitId.length == 0) {
            NSString *errorStr = @"unitid is empty";
            NSLog(@"%@: loadAD: error = %@", TAG, errorStr);
            NSError *error = [AlxTopOnBaseManager errorWithCode:-100 message:errorStr];
            [self.adStatusBridge atOnAdLoadFailed:error adExtra:@{}];
            return;
        }
        NSLog(@"%@: loadAD: unitid = %@", TAG, unitId);
        
        self.nativeAdLoader = [[AlxNativeAdLoader alloc] initWithAdUnitID:unitId];
        self.nativeAdLoader.delegate = [self getNativeDelegate];
        self.nativeDelegate.nativeEvent = self.nativeEvent;
        
        NSLog(@"%@: start loading ad with unitId: %@", TAG, unitId);
        AlxAdRequest *req = [self buildAdRequestWithArgument:argument];
        [self.nativeAdLoader loadAdWithRequest:req];
    });
}

#pragma mark - 渲染类 / Renderer Class

// 实现协议中的类方法，返回对应的渲染类
// Implement the protocol class method; return the corresponding renderer class.
+ (Class)rendererClass {
    NSLog(@"%@: rendererClass", TAG);
    return [AlxTopOnNativeRender class];
}

@end
