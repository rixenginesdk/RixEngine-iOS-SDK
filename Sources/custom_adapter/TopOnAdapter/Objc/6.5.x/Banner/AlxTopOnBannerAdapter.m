//
//  AlxTopOnBannerAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnBannerAdapter.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnBannerDelegate.h"

static NSString *const TAG = @"AlxTopOnBannerAdapter";

@interface AlxTopOnBannerAdapter ()
// Alx SDK 的 Banner 广告对象 / Alx SDK banner ad object
@property (nonatomic, strong, nullable) AlxBannerAdView *bannerAd;
// 广告事件代理 / Ad event delegate
@property (nonatomic, strong, nullable) AlxTopOnBannerDelegate *bannerDelegate;
@end

@implementation AlxTopOnBannerAdapter

#pragma mark - 懒加载 / Lazy Load

- (AlxTopOnBannerDelegate *)getBannerDelegate {
    if (_bannerDelegate == nil) {
        _bannerDelegate = [[AlxTopOnBannerDelegate alloc] init];
        _bannerDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _bannerDelegate;
}

#pragma mark - 广告加载 / Ad Load (ATBaseBannerAdapterProtocol)

// 实现广告加载方法（TopOn 6.5.x 新架构）
// Implement the ad loading method (TopOn 6.5.x new architecture)
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    NSLog(@"%@: loadAD", TAG);
    NSLog(@"%@: loadAD: isMainThread=%@", TAG, [NSThread isMainThread] ? @"YES" : @"NO");
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.bannerDelegate = [[AlxTopOnBannerDelegate alloc] init];
        self.bannerDelegate.adStatusBridge = self.adStatusBridge;
        self.bannerDelegate.onAdLoaded = [self beginBiddingRequestWithArgument:argument];
        NSString *unitId = [AlxTopOnBaseManager parseUnitIDFromServerInfo:argument.serverContentDic];
        if (!unitId || unitId.length == 0) {
            NSString *errorStr = @"unitid is empty";
            NSLog(@"%@: loadAD: error = %@", TAG, errorStr);
            NSError *error = [AlxTopOnBaseManager errorWithCode:-100 message:errorStr];
            [self.adStatusBridge atOnAdLoadFailed:error adExtra:nil];
            return;
        }
        NSLog(@"%@: loadAD: unitid = %@", TAG, unitId);
        
        CGSize bannerSize = CGSizeMake(320, 50);
        ATUnitGroupModel *unitGroupModel = argument.serverContentDic[kATAdapterCustomInfoUnitGroupModelKey];
        if (!CGSizeEqualToSize(argument.bannerSize, CGSizeZero) && [unitGroupModel isKindOfClass:[ATUnitGroupModel class]]) {
            bannerSize = argument.bannerSize;
            NSLog(@"%@: loadAD: width = %.2f, height = %.2f", TAG, bannerSize.width, bannerSize.height);
        }
        
        self.bannerAd = [[AlxBannerAdView alloc] initWithFrame:CGRectMake(0, 0, bannerSize.width, bannerSize.height)];
        
        // ⚠️ 注意：delegate 应该设置为 bannerDelegate，而不是 adStatusBridge
        // ⚠️ Note: delegate must be set to bannerDelegate, not adStatusBridge
        self.bannerAd.delegate = [self getBannerDelegate];
        self.bannerAd.refreshInterval = 0;
        self.bannerAd.translatesAutoresizingMaskIntoConstraints = NO;
        
        NSLog(@"%@: start loading ad with unitId: %@", TAG, unitId);
        AlxAdRequest *req = [self buildAdRequestWithArgument:argument];
        [self.bannerAd loadAdWithAdUnitId:unitId request:req];
    });
}

#pragma mark - 广告就绪检查 / Ad Ready Check

+ (BOOL)adReadyWithCustomObject:(id)customObject info:(NSDictionary *)info {
    NSLog(@"%@: adReady", TAG);
    if ([customObject isKindOfClass:[AlxBannerAdView class]]) {
        NSLog(@"%@: adReady true", TAG);
        return YES;
    } else {
        NSLog(@"%@: adReady false", TAG);
        return NO;
    }
}

#pragma mark - 广告展示 / Show Ad

+ (void)showBanner:(ATBanner *)banner inView:(UIView *)view presentingViewController:(UIViewController *)viewController {
    NSLog(@"%@: showBanner", TAG);
    AlxBannerAdView *bannerView = banner.customObject;
    if (!bannerView) {
        NSLog(@"%@: showBanner banner is nil", TAG);
        return;
    }
    
    bannerView.rootViewController = viewController;
    for (UIView *subview in view.subviews) {
        [subview removeFromSuperview];
    }
    [view addSubview:bannerView];
}

@end
