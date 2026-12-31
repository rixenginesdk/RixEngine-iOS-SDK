//
//  AlxTopOnInterstitialAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnInterstitialAdapter.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnInterstitialDelegate.h"

static NSString *const TAG = @"AlxTopOnInterstitialAdapter";

@interface AlxTopOnInterstitialAdapter ()
// Alx SDK 插屏广告对象 / Alx SDK interstitial ad object
@property (nonatomic, strong, nullable) AlxInterstitialAd *interstitialAd;
// 广告事件代理 / Ad event delegate
@property (nonatomic, strong) AlxTopOnInterstitialDelegate *interstitialDelegate;
@end

@implementation AlxTopOnInterstitialAdapter

#pragma mark - 懒加载 / Lazy Load

- (AlxTopOnInterstitialDelegate *)getInterstitialDelegate {
    if (_interstitialDelegate == nil) {
        _interstitialDelegate = [[AlxTopOnInterstitialDelegate alloc] init];
    }
    _interstitialDelegate.adStatusBridge = self.adStatusBridge;
    return _interstitialDelegate;
}

#pragma mark - 广告加载 / Ad Load

- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    NSLog(@"%@: loadAD(with:)", TAG);
    NSLog(@"%@: loadAD: isMainThread=%@", TAG, [NSThread isMainThread] ? @"YES" : @"NO");
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.interstitialDelegate = [[AlxTopOnInterstitialDelegate alloc] init];
        self.interstitialDelegate.adStatusBridge = self.adStatusBridge;
        self.interstitialDelegate.onAdLoaded = [self beginBiddingRequestWithArgument:argument];
        NSString *unitId = [AlxTopOnBaseManager parseUnitIDFromServerInfo:argument.serverContentDic];
        if (!unitId || unitId.length == 0) {
            NSString *errorStr = @"unitid is empty";
            NSLog(@"%@: loadAD: error = %@", TAG, errorStr);
            NSError *error = [AlxTopOnBaseManager errorWithCode:-100 message:errorStr];
            [self.adStatusBridge atOnAdLoadFailed:error adExtra:@{}];
            return;
        }
        NSLog(@"%@: loadAD: unitid = %@", TAG, unitId);
        
        self.interstitialAd = [[AlxInterstitialAd alloc] init];
        self.interstitialAd.delegate = [self getInterstitialDelegate];
        self.interstitialDelegate.interstitialAd = self.interstitialAd;
        
        NSLog(@"%@: start loading ad with unitId: %@", TAG, unitId);
        AlxAdRequest *req = [self buildAdRequestWithArgument:argument];
        [self.interstitialAd loadAdWithAdUnitId:unitId request:req];
    });
}

#pragma mark - 广告就绪检查（实例方法）/ Ad Ready Check (Instance Method)

- (BOOL)adReadyInterstitialWithInfo:(NSDictionary *)info {
    NSLog(@"%@: adReadyInterstitialWithInfo", TAG);
    
    // 检查广告对象是否准备好 / Check whether the ad object is ready
    if (self.interstitialAd) {
        NSLog(@"%@: adReady = YES", TAG);
        return YES;
    }
    
    NSLog(@"%@: adReady = NO", TAG);
    return NO;
}

#pragma mark - 展示广告（实例方法）/ Show Ad (Instance Method)

- (void)showInterstitialInViewController:(UIViewController *)viewController {
    NSLog(@"%@: showInterstitialInViewController", TAG);
    
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.interstitialAd) {
            // 展示广告 / Show the ad
            [self.interstitialAd showAdWithPresent:viewController];
            NSLog(@"%@: ad shown", TAG);
        } else {
            NSLog(@"%@: interstitialAd is nil", TAG);
        }
    });
}

@end
