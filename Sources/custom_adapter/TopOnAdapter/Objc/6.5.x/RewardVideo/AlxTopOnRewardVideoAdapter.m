//
//  AlxTopOnRewardVideoAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnRewardVideoAdapter.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnRewardVideoDelegate.h"

static NSString *const TAG = @"AlxTopOnRewardVideoAdapter";

@interface AlxTopOnRewardVideoAdapter ()
// Alx SDK 激励视频广告对象 / Alx SDK rewarded video ad object
@property (nonatomic, strong, nullable) AlxRewardVideoAd *rewardedAd;
// 广告事件代理 / Ad event delegate
@property (nonatomic, strong) AlxTopOnRewardVideoDelegate *rewardVideoDelegate;
@end

@implementation AlxTopOnRewardVideoAdapter

#pragma mark - 懒加载 / Lazy Load

- (AlxTopOnRewardVideoDelegate *)getRewardVideoDelegate {
    if (_rewardVideoDelegate == nil) {
        _rewardVideoDelegate = [[AlxTopOnRewardVideoDelegate alloc] init];
    }
    _rewardVideoDelegate.adStatusBridge = self.adStatusBridge;
    return _rewardVideoDelegate;
}

#pragma mark - 广告加载 / Ad Load

- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    NSLog(@"%@: loadAD(with:)", TAG);
    NSLog(@"%@: loadAD: isMainThread=%@", TAG, [NSThread isMainThread] ? @"YES" : @"NO");
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.rewardVideoDelegate = [[AlxTopOnRewardVideoDelegate alloc] init];
        self.rewardVideoDelegate.adStatusBridge = self.adStatusBridge;
        self.rewardVideoDelegate.onAdLoaded = [self beginBiddingRequestWithArgument:argument];
        NSString *unitId = [AlxTopOnBaseManager parseUnitIDFromServerInfo:argument.serverContentDic];
        if (!unitId || unitId.length == 0) {
            NSString *errorStr = @"unitid is empty";
            NSLog(@"%@: loadAD: error = %@", TAG, errorStr);
            NSError *error = [AlxTopOnBaseManager errorWithCode:-100 message:errorStr];
            [self.adStatusBridge atOnAdLoadFailed:error adExtra:@{}];
            return;
        }
        NSLog(@"%@: loadAD: unitid = %@", TAG, unitId);
        
        self.rewardedAd = [[AlxRewardVideoAd alloc] init];
        self.rewardedAd.delegate = [self getRewardVideoDelegate];
        self.rewardVideoDelegate.rewardedAd = self.rewardedAd;
        
        NSLog(@"%@: start loading ad with unitId: %@", TAG, unitId);
        AlxAdRequest *req = [self buildAdRequestWithArgument:argument];
        [self.rewardedAd loadAdWithAdUnitId:unitId request:req];
    });
}

#pragma mark - 广告就绪检查（实例方法）/ Ad Ready Check (Instance Method)

- (BOOL)adReadyRewardedWithInfo:(NSDictionary *)info {
    NSLog(@"%@: adReadyRewardedWithInfo", TAG);
    
    // 检查广告对象是否准备好 / Check whether the ad object is ready
    if (self.rewardedAd) {
        NSLog(@"%@: adReady = YES", TAG);
        return YES;
    }
    
    NSLog(@"%@: adReady = NO", TAG);
    return NO;
}

#pragma mark - 展示广告（实例方法）/ Show Ad (Instance Method)

- (void)showRewardedVideoInViewController:(UIViewController *)viewController {
    NSLog(@"%@: showRewardedVideoInViewController", TAG);
    
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.rewardedAd) {
            // 展示广告 / Show the ad
            [self.rewardedAd showAdWithPresent:viewController];
            NSLog(@"%@: ad shown", TAG);
        } else {
            NSLog(@"%@: rewardedAd is nil", TAG);
        }
    });
}

@end
