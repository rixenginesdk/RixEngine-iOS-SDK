//
//  AlxTopOnSplashAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnSplashAdapter.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnSplashDelegate.h"

static NSString *const TAG = @"AlxTopOnSplashAdapter";

@interface AlxTopOnSplashAdapter ()

@property (nonatomic, strong, nullable) AlxSplashAd *splashAd;
@property (nonatomic, strong, nullable) AlxTopOnSplashDelegate *splashDelegate;

@end

@implementation AlxTopOnSplashAdapter

@synthesize adStatusBridge = _adStatusBridge;

#pragma mark - Lazy Load

- (AlxTopOnSplashDelegate *)getSplashDelegate {
    if (!_splashDelegate) {
        _splashDelegate = [[AlxTopOnSplashDelegate alloc] init];
        _splashDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _splashDelegate;
}

#pragma mark - ATBaseSplashAdapterProtocol Ad Load

- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    NSLog(@"%@: loadAD", TAG);
    NSLog(@"%@: loadAD: isMainThread=%@", TAG, [NSThread isMainThread] ? @"YES" : @"NO");

    dispatch_async(dispatch_get_main_queue(), ^{
        self.splashDelegate = [[AlxTopOnSplashDelegate alloc] init];
        self.splashDelegate.adStatusBridge = self.adStatusBridge;
        self.splashDelegate.onAdLoaded = [self beginBiddingRequestWithArgument:argument];
        NSString *unitId = [AlxTopOnBaseManager parseUnitIDFromServerInfo:argument.serverContentDic];
        if (!unitId || unitId.length == 0) {
            NSString *errorStr = @"unitid is empty";
            NSLog(@"%@: loadAD: error = %@", TAG, errorStr);
            NSError *error = [AlxTopOnBaseManager errorWithCode:-100 message:errorStr];
            [self notifyLoadFailed:error];
            return;
        }
        NSLog(@"%@: loadAD: unitid = %@", TAG, unitId);

        // 提取自定义底部视图 (若有)
        UIView *bottomView = nil;
        if ([argument.localInfoDic[kATSplashExtraNewBottomViewKey] isKindOfClass:[UIView class]]) {
            bottomView = argument.localInfoDic[kATSplashExtraNewBottomViewKey];
        } else if ([argument.serverContentDic[kATSplashExtraNewBottomViewKey] isKindOfClass:[UIView class]]) {
            bottomView = argument.serverContentDic[kATSplashExtraNewBottomViewKey];
        } else if ([argument.localInfoDic[kATSplashExtraContainerViewKey] isKindOfClass:[UIView class]]) {
            bottomView = argument.localInfoDic[kATSplashExtraContainerViewKey];
        }

        // 提取 autoCloseOnFinish 配置 (若有，默认 NO)
        BOOL autoClose = NO;
        if (argument.localInfoDic[@"autoCloseOnFinish"]) {
            autoClose = [argument.localInfoDic[@"autoCloseOnFinish"] boolValue];
        } else if (argument.serverContentDic[@"autoCloseOnFinish"]) {
            autoClose = [argument.serverContentDic[@"autoCloseOnFinish"] boolValue];
        } else if (argument.localInfoDic[@"auto_close"]) {
            autoClose = [argument.localInfoDic[@"auto_close"] boolValue];
        } else if (argument.serverContentDic[@"auto_close"]) {
            autoClose = [argument.serverContentDic[@"auto_close"] boolValue];
        } else if (argument.localInfoDic[@"is_auto_close"]) {
            autoClose = [argument.localInfoDic[@"is_auto_close"] boolValue];
        } else if (argument.serverContentDic[@"is_auto_close"]) {
            autoClose = [argument.serverContentDic[@"is_auto_close"] boolValue];
        }

        self.splashAd = [[AlxSplashAd alloc] init];
        self.splashAd.delegate = [self getSplashDelegate];
        self.splashDelegate.splashAd = self.splashAd;
        self.splashAd.customBottomView = bottomView;
        self.splashAd.autoCloseOnFinish = autoClose;

        NSLog(@"%@: start loading splash ad with unitId: %@", TAG, unitId);
        AlxAdRequest *req = [self buildAdRequestWithArgument:argument];
        [self.splashAd loadAdWithAdUnitId:unitId request:req];
    });
}

#pragma mark - Helper Notifications

- (void)notifySplashLoaded:(NSDictionary *)adExtra {
    [self.adStatusBridge atOnSplashAdLoadedExtra:adExtra];
}

- (void)notifyLoadFailed:(NSError *)error {
    [self.adStatusBridge atOnAdLoadFailed:error adExtra:nil];
}

#pragma mark - Ad Ready Check

- (BOOL)adReadySplashWithInfo:(NSDictionary *)info {
    NSLog(@"%@: adReadySplashWithInfo", TAG);
    if (self.splashAd && [self.splashAd isReady]) {
        NSLog(@"%@: adReady = YES", TAG);
        return YES;
    }
    NSLog(@"%@: adReady = NO", TAG);
    return NO;
}

+ (BOOL)adReadyWithCustomObject:(id)customObject info:(NSDictionary *)info {
    if ([customObject isKindOfClass:[AlxSplashAd class]]) {
        return [(AlxSplashAd *)customObject isReady];
    }
    return NO;
}

#pragma mark - Show Splash Ad

- (void)showSplashAdInWindow:(UIWindow *)window inViewController:(UIViewController *)inViewController parameter:(NSDictionary *)parameter {
    NSLog(@"%@: showSplashAdInWindow:inViewController:parameter:", TAG);
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!self.splashAd) {
            NSLog(@"%@: splashAd is nil", TAG);
            return;
        }

        if (parameter) {
            if ([parameter[kATSplashExtraNewBottomViewKey] isKindOfClass:[UIView class]]) {
                self.splashAd.customBottomView = parameter[kATSplashExtraNewBottomViewKey];
            } else if ([parameter[kATSplashExtraContainerViewKey] isKindOfClass:[UIView class]]) {
                self.splashAd.customBottomView = parameter[kATSplashExtraContainerViewKey];
            }

            if (parameter[@"autoCloseOnFinish"]) {
                self.splashAd.autoCloseOnFinish = [parameter[@"autoCloseOnFinish"] boolValue];
            } else if (parameter[@"auto_close"]) {
                self.splashAd.autoCloseOnFinish = [parameter[@"auto_close"] boolValue];
            } else if (parameter[@"is_auto_close"]) {
                self.splashAd.autoCloseOnFinish = [parameter[@"is_auto_close"] boolValue];
            }
        }

        [self.splashAd showAdInWindow:window];
    });
}

@end
