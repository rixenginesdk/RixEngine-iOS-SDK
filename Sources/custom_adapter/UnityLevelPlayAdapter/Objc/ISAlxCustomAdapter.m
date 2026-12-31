//
//  ISAlxCustomAdapter.m
//  AlxAdsOCDemo
//
//  LevelPlay (Unity IronSource) 自定义网络基础适配器
//  LevelPlay (Unity IronSource) Custom Network Base Adapter
//  文档参考 / Documentation: https://docs.unity.com/zh-cn/grow/levelplay/sdk/ios/build-custom-adapter
//

#import "ISAlxCustomAdapter.h"
#import "AlxLevelPlayMetaInfo.h"
#import <AlxAds/AlxAds-Swift.h>

static NSString *const TAG = @"AlxUnityLevelPlayBaseCustomAdapter";

@implementation ISAlxCustomAdapter

static BOOL _isInitialized = NO;

+ (BOOL)isInitialized {
    return _isInitialized;
}

+ (void)setIsInitialized:(BOOL)value {
    _isInitialized = value;
}

#pragma mark - ISBaseNetworkAdapter

/// LevelPlay 会在初始化流程中调用此方法（可能被多次调用）
/// adData.configuration 包含 LevelPlay 平台配置的 app 级参数: appid / sid / token
///
/// Called by LevelPlay during initialization (may be called multiple times).
/// adData.configuration contains app-level parameters configured on the LevelPlay platform: appid / sid / token
- (void)init:(ISAdData *)adData delegate:(id<ISNetworkInitializationDelegate>)delegate {
    NSLog(@"%@: init", TAG);
    NSLog(@"%@: alx-sdk-version:%@", TAG, [AlxSdk getSDKVersion]);
    NSLog(@"%@: unity-levelplay-sdk-version:%@", TAG, [LevelPlay sdkVersion]);
    NSLog(@"%@: unity-levelplay-adapter-version:%@", TAG, AlxLevelPlayMetaInfo.ADAPTER_VERSION);

    NSString *appid = adData.configuration[@"appid"];
    NSString *sid   = adData.configuration[@"sid"];
    NSString *token = adData.configuration[@"token"];

    if (!appid || !sid || !token) {
        NSString *msg = @"init failed: appid / sid / token is empty";
        NSLog(@"%@: %@", TAG, msg);
        [delegate onInitDidFailWithErrorCode:ISAdapterErrorMissingParams
                               errorMessage:msg];
        return;
    }

    if (_isInitialized) {
        NSLog(@"%@: already initialized", TAG);
        [delegate onInitDidSucceed];
        return;
    }

    // 主线程初始化 AlxAds SDK
    // Initialize AlxAds SDK on the main thread
    dispatch_async(dispatch_get_main_queue(), ^{
        [ISAlxCustomAdapter setUnitySDKInfo];
        NSLog(@"%@: initializeSDK token=%@ sid=%@ appid=%@", TAG, token, sid, appid);
        [AlxSdk initializeSDKWithToken:token sid:sid appId:appid];
        _isInitialized = YES;
        NSLog(@"%@: initializeSDK success", TAG);
        [delegate onInitDidSucceed];
    });
}

#pragma mark - SDK 版本与适配器版本 / SDK & Adapter Versions

- (NSString *)networkSDKVersion {
    return [AlxSdk getSDKVersion];
}

- (NSString *)adapterVersion {
    return AlxLevelPlayMetaInfo.ADAPTER_VERSION;
}

#pragma mark - 共享初始化辅助方法 / Shared Init Helper

+ (void)initSdkWithAdData:(ISAdData *)adData {
    if (_isInitialized) {
        return;
    }
    NSString *appid = adData.configuration[@"appid"];
    NSString *sid   = adData.configuration[@"sid"];
    NSString *token = adData.configuration[@"token"];
    if (!appid || !sid || !token) {
        NSLog(@"%@: initSdk failed: missing params", TAG);
        return;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        [self setUnitySDKInfo];
        [AlxSdk initializeSDKWithToken:token sid:sid appId:appid];
        _isInitialized = YES;
        NSLog(@"%@: initSdk success", TAG);
    });
}

+ (void)setUnitySDKInfo {
    NSDictionary *data = @{
        @"sdk_name": @"UnityLevelPlay",
        @"sdk_version": [LevelPlay sdkVersion] ?: @"",
        @"adapter_version": AlxLevelPlayMetaInfo.ADAPTER_VERSION
    };
    [AlxSdk addExtraParametersWithKey:@"alx_adapter" value:data];
}

@end
