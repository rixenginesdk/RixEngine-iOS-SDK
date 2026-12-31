//
//  AlxTopOnRewardVideoEvent.m
//  AlxAdsOCDemo
//

#import "AlxTopOnRewardVideoEvent.h"
#import "AlxTopOnBaseManager.h"
#import "AlxTopOnBiddingRequestManager.h"

static NSString *const TAG = @"AlxTopOnRewardVideoEvent";

@interface AlxTopOnRewardVideoEvent ()
@property (nonatomic, assign) BOOL isRewarded;
@end

@implementation AlxTopOnRewardVideoEvent

- (void)rewardVideoAdLoad:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdLoad", TAG);
    if (self.isC2SBiding) {
        [AlxTopOnBiddingRequestManager disposeLoadSuccessWithPrice:[ad getPrice]
                                                            unitID:[AlxTopOnBaseManager parseUnitIDFromServerInfo:self.serverInfo]];
        self.isC2SBiding = NO;
    } else {
        [self trackRewardedVideoAdLoaded:ad adExtra:nil];
    }
}

- (void)rewardVideoAdFailToLoad:(AlxRewardVideoAd *)ad didFailWithError:(NSError *)error {
    NSLog(@"%@: rewardVideoAdFailToLoad: %@", TAG, error.localizedDescription);
    if (self.isC2SBiding) {
        [AlxTopOnBiddingRequestManager disposeLoadFailWithError:error
                                                         unitID:[AlxTopOnBaseManager parseUnitIDFromServerInfo:self.serverInfo]];
    } else {
        [self trackRewardedVideoAdLoadFailed:error];
    }
}

- (void)rewardVideoAdImpression:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdImpression", TAG);
    [self trackRewardedVideoAdShow];
}

- (void)rewardVideoAdClick:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdClick", TAG);
    [self trackRewardedVideoAdClick];
}

- (void)rewardVideoAdClose:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdClose", TAG);
    [self trackRewardedVideoAdCloseRewarded:self.isRewarded extra:@{}];
}

- (void)rewardVideoAdPlayStart:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdPlayStart", TAG);
    [self trackRewardedVideoAdVideoStart];
}

- (void)rewardVideoAdPlayEnd:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdPlayEnd", TAG);
    [self trackRewardedVideoAdVideoEnd];
}

- (void)rewardVideoAdReward:(AlxRewardVideoAd *)ad {
    NSLog(@"%@: rewardVideoAdReward", TAG);
    self.isRewarded = YES;
    [self trackRewardedVideoAdRewarded];
}

- (void)rewardVideoAdPlayFail:(AlxRewardVideoAd *)ad didFailWithError:(NSError *)error {
    NSLog(@"%@: rewardVideoAdPlayFail", TAG);
    [self trackRewardedVideoAdPlayEventWithError:error];
}

- (NSString *)networkUnitId {
    return [AlxTopOnBaseManager parseUnitIDFromServerInfo:self.serverInfo] ?: @"";
}

- (void)dealloc {
    NSLog(@"%@: dealloc", TAG);
}

@end
