//
//  AlxTopOnInitAdapter.m
//  AlxAdsOCDemo
//

#import "AlxTopOnInitAdapter.h"
#import "AlxTopOnMetaInfo.h"
#import <AdSupport/AdSupport.h>

static NSString *const TAG = @"AlxTopOnBaseInitAdapter";

@implementation AlxTopOnInitAdapter

/// 初始化 Ad SDK
/// Initialize the Ad SDK.
/// - Parameter adInitArgument: 包含后台配置信息的参数对象 / Parameter object containing server configuration info.
- (void)initWithInitArgument:(ATAdInitArgument *)adInitArgument {
    NSLog(@"AlxTopOnInitAdapter: initWith");
    NSLog(@"%@: alx-sdk-version:%@", TAG, [AlxSdk getSDKVersion]);
    NSLog(@"%@: topon-sdk-version:%@", TAG, [[ATAPI sharedInstance] version]);
    NSLog(@"%@: topon-adapter-version:%@", TAG, [AlxTopOnMetaInfo ADAPTER_VERSION]);
    
    // 从 adInitArgument 对象中获取后台配置的信息
    // Retrieve server-configured parameters from the adInitArgument object
    NSString *appid = adInitArgument.serverContentDic[@"appid"];
    NSString *sid = adInitArgument.serverContentDic[@"sid"];
    NSString *token = adInitArgument.serverContentDic[@"token"];
    
    // 参数检查 / Parameter validation
    if (!appid || !sid || !token) {
        NSString *errorStr = @"initialize alx params: appid or sid or token is empty";
        NSLog(@"AlxTopOnInitAdapter: error: %@", errorStr);
        NSError *error = [NSError errorWithDomain:@"AlxTopOnAdapter" code:-100 userInfo:@{NSLocalizedDescriptionKey: errorStr}];
        // 通知 TopOn SDK 初始化失败 / Notify TopOn SDK of initialization failure
        [self notificationNetworkInitFail:error];
        return;
    }
    
    NSString *debug = adInitArgument.serverContentDic[@"isdebug"];
    NSLog(@"AlxTopOnInitAdapter: appid = %@, sid = %@, token = %@, debug = %@", appid, sid, token, debug ?: @"nil");
    
    dispatch_async(dispatch_get_main_queue(), ^{
        // 上报适配器信息 / Report adapter info
        [self setTopOnSDKInfo];
        // 上报信息要在RixSDK初始化之前完成
        [AlxSdk initializeSDKWithToken:token sid:sid appId:appid];
        
        // 设置调试模式 / Set debug mode
        if (debug.length > 0) {
            if ([debug.lowercaseString isEqualToString:@"true"]) {
                [AlxSdk setDebug:YES];
            } else if ([debug.lowercaseString isEqualToString:@"false"]) {
                [AlxSdk setDebug:NO];
            }
        }
        
        // 设置隐私合规 / Configure privacy compliance
        NSInteger gdprFlag = [[NSUserDefaults standardUserDefaults] integerForKey:@"IABTCF_gdprApplies"];
        NSString *gdprConsent = [[NSUserDefaults standardUserDefaults] stringForKey:@"IABTCF_TCString"];
        
        if (gdprFlag == 1) {
            [AlxSdk setGDPRConsent:YES];
        } else {
            [AlxSdk setGDPRConsent:NO];
        }
        [AlxSdk setGDPRConsentMessage:gdprConsent ?: @""];
        
        NSLog(@"AlxTopOnInitAdapter: init success");
        // ⚠️ 注意：通知 TopOn SDK 初始化成功
        // ⚠️ Note: Notify TopOn SDK of successful initialization
        [self notificationNetworkInitSuccess];
    });
}

/// 返回广告平台 SDK 的版本号
/// Returns the version number of the ad platform SDK.
- (nullable NSString *)sdkVersion {
    return [AlxSdk getSDKVersion];
}

/// 返回适配器版本号
/// Returns the adapter version number.
- (nullable NSString *)adapterVersion {
    return [AlxTopOnMetaInfo ADAPTER_VERSION];
}

- (void)setTopOnSDKInfo {
    // 上报适配器信息 / Report adapter info
    NSDictionary *data = @{
        @"sdk_name": @"TopOn",
        @"sdk_version": [[ATAPI sharedInstance] version] ?: @"",
        @"adapter_version": [AlxTopOnMetaInfo ADAPTER_VERSION]
    };
    [AlxSdk addExtraParametersWithKey:@"alx_adapter" value:data];
}

@end
