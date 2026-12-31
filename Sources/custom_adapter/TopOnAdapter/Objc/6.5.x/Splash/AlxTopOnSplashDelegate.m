//
//  AlxTopOnSplashDelegate.m
//  AlxAdsOCDemo
//

#import "AlxTopOnSplashDelegate.h"

static NSString *const TAG = @"AlxTopOnSplashDelegate";

@implementation AlxTopOnSplashDelegate

#pragma mark - AlxSplashAdDelegate

- (void)splashAdDidLoad:(AlxSplashAd *)ad {
    NSLog(@"%@: splashAdDidLoad", TAG);
    self.splashAd = ad;
    if (self.onAdLoaded && !self.onAdLoaded(ad)) {
        return;
    }

    double rawPrice = [ad getPrice];
    double price = (isfinite(rawPrice) && rawPrice >= 0) ? rawPrice : 0;
    NSMutableDictionary *adExtra = [NSMutableDictionary dictionary];
    NSString *priceStr = [NSString stringWithFormat:@"%@", @(price)];
    adExtra[ATAdSendC2SBidPriceKey] = priceStr;
    adExtra[ATAdSendC2SCurrencyTypeKey] = @(ATBiddingCurrencyTypeUS);
    NSLog(@"%@: splashAdDidLoad: price = %@", TAG, priceStr);

    adExtra[kATAdAssetsCustomObjectKey] = ad;
    [self notifySplashLoaded:adExtra];
}

- (void)splashAdDidFailToLoad:(AlxSplashAd *)ad didFailWithError:(NSError *)error {
    NSLog(@"%@: splashAdDidFailToLoad: %@", TAG, error.localizedDescription);
    [self notifyLoadFailed:error];
}

- (void)splashAdDidShow:(AlxSplashAd *)ad {
    NSLog(@"%@: splashAdDidShow", TAG);
    [self notifyAdShow];
}

- (void)splashAdDidClick:(AlxSplashAd *)ad {
    NSLog(@"%@: splashAdDidClick", TAG);
    [self notifyAdClick];
}

- (void)splashAdDidClose:(AlxSplashAd *)ad {
    NSLog(@"%@: splashAdDidClose", TAG);
    [self notifyAdClosed];
}

- (void)splashAdRenderDidFail:(AlxSplashAd *)ad didFailWithError:(NSError *)error {
    NSLog(@"%@: splashAdRenderDidFail: %@", TAG, error.localizedDescription);
    [self notifyAdShowFailed:error];
}

- (void)splashAdCountdown:(AlxSplashAd *)ad countdown:(NSInteger)countdown {
    NSLog(@"%@: splashAdCountdown: %ld", TAG, (long)countdown);
    [self.adStatusBridge atOnSplashAdCountdownTime:countdown];
}

#pragma mark - Helper Notifications

- (void)notifySplashLoaded:(NSDictionary *)adExtra {
    [self.adStatusBridge atOnSplashAdLoadedExtra:adExtra];
}

- (void)notifyLoadFailed:(NSError *)error {
    [self.adStatusBridge atOnAdLoadFailed:error adExtra:nil];
}

- (void)notifyAdShow {
    [self.adStatusBridge atOnAdShow:@{}];
}

- (void)notifyAdClick {
    [self.adStatusBridge atOnAdClick:@{}];
}

- (void)notifyAdClosed {
    [self.adStatusBridge atOnAdClosed:@{}];
}

- (void)notifyAdShowFailed:(NSError *)error {
    [self.adStatusBridge atOnAdShowFailed:error extra:nil];
}

@end
