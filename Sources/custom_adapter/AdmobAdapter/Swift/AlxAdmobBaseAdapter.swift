//
//  AlxAdmobBaseAdapter.swift
//

import Foundation
import GoogleMobileAds
import AlxAds

@objcMembers
@objc(AlxAdmobBaseAdapter)
public class AlxAdmobBaseAdapter: NSObject, MediationAdapter {
    
    private static let TAG = "AlxAdmobBaseAdapter"
    private static let PARAMETER = "parameter"
    
    public static var isInitialized:Bool = false
    
    public static func adapterVersion() -> VersionNumber {
        let versionComponents = AlxAdmobMetaInfo.ADAPTER_VERSION.components(
            separatedBy: ".")
        var version = VersionNumber()
        if versionComponents.count >= 3 {
            version.majorVersion = Int(versionComponents[0]) ?? 0
            version.minorVersion = Int(versionComponents[1]) ?? 0
            version.patchVersion = Int(versionComponents[2]) ?? 0
        }
        return version
    }
    
    public static func adSDKVersion() -> VersionNumber {
        let versionComponents = AlxSdk.getSDKVersion().components(separatedBy: ".")
        var version = VersionNumber()
        if versionComponents.count >= 3 {
            version.majorVersion = Int(versionComponents[0]) ?? 0
            version.minorVersion = Int(versionComponents[1]) ?? 0
            version.patchVersion = Int(versionComponents[2]) ?? 0
        }
        return version
    }
    
    public static func networkExtrasClass() -> (any AdNetworkExtras.Type)? {
        return AlxAdmobNetworkExtras.self
    }
    
    public static func setUp(with configuration: MediationServerConfiguration,
                                  completionHandler: GADMediationAdapterSetUpCompletionBlock) {
        print("\(TAG): setUp")
        // 在此处初始化自定义事件所对应的 SDK，初始化完成后调用 completionHandler 通知成功
        // This is where you will initialize the SDK that this custom event is built for.
        // Upon finishing the SDK initialization, call the completion handler with success.
        
        if AlxAdmobBaseAdapter.isInitialized {
            let errorStr = "The alx sdk has been initialized"
            print("\(AlxAdmobBaseAdapter.TAG): \(errorStr)")
            completionHandler(NSError(domain: errorStr, code: -100))
            return
        }
        
        for items in configuration.credentials {
            let result = AlxAdmobBaseAdapter.initSdk(for: items.settings)
            if result.success {
                completionHandler(nil)
                return
            }
        }
        completionHandler(nil)
    }
    
    
    required public override init() {
        super.init()
        print("\(AlxAdmobBaseAdapter.TAG): init")
    }
    
    // MARK: - 解析广告参数 / Parse Ad Parameters
    public static func parseAdparameter(for parameters: MediationCredentials)-> [String:Any]?{
        guard let params:String = parameters.settings[AlxAdmobBaseAdapter.PARAMETER] as? String else{
            let errorStr="The parameter field is not found in the adConfiguration object"
            print("\(AlxAdmobBaseAdapter.TAG): \(errorStr)")
            return nil
        }
        
        guard let data = params.data(using: .utf8) else{
            print("\(AlxAdmobBaseAdapter.TAG): parameter: Data obj is nil")
            return nil
        }
        do{
            let json = try JSONSerialization.jsonObject(with: data,options: []) as! [String:Any]
            return json
        }catch{
            print("\(AlxAdmobBaseAdapter.TAG): parameter parse error: \(error.localizedDescription)")
        }
        return nil
    }
    
    
    // MARK: - SDK 初始化 / SDK Initialization
    @discardableResult
    public static func initSdk(for parameters: [String:Any]?)->(success:Bool,error:String){
        print("\(AlxAdmobBaseAdapter.TAG): alx-sdk-version:\(AlxSdk.getSDKVersion())")
        print("\(AlxAdmobBaseAdapter.TAG): admob-sdk-version:\(string(for: MobileAds.shared.versionNumber))")
        print("\(AlxAdmobBaseAdapter.TAG): admob-adapter-version:\(AlxAdmobMetaInfo.ADAPTER_VERSION)")
        
        guard let parameters = parameters else {
            let errorStr="initialize alx params is empty"
            print("\(AlxAdmobBaseAdapter.TAG): error: \(errorStr)")
            return (success:false,error:errorStr)
        }
        
        // 从 parameters 中获取参数字符串
        // Retrieve the parameter string from the parameters dictionary
        guard let paramsStr = parameters["parameter"] as? String else {
            let errorStr = "parameter string is missing or not a string"
            print("\(AlxAdmobBaseAdapter.TAG): error: \(errorStr)")
            return (success: false, error: errorStr)
        }
        
        // 将 JSON 字符串转换为 Data 类型
        // Convert the JSON string to a Data object
        guard let admobJSONData = paramsStr.data(using: .utf8) else {
            let errorStr = "failed to convert parameter string to data"
            print("\(AlxAdmobBaseAdapter.TAG): error: \(errorStr)")
            return (success: false, error: errorStr)
        }
        
        // 将 Data 类型转为 JSON 字典
        // Parse the Data object into a JSON dictionary
        guard let paramsDict = (try? JSONSerialization.jsonObject(with: admobJSONData, options: [])) as? [String: Any] else {
            let errorStr = "failed to parse parameter JSON"
            print("\(AlxAdmobBaseAdapter.TAG): error: \(errorStr)")
            return (success: false, error: errorStr)
        }
        
        let appid = paramsDict["appid"] as? String
        let sid = paramsDict["sid"] as? String
        let token = paramsDict["token"] as? String
        let debug:String? = paramsDict["isdebug"] as? String
        
        guard let appid=appid,let sid=sid,let token=token else{
            let errorStr="initialize alx params: appid or sid or token is empty"
            print("\(AlxAdmobBaseAdapter.TAG): error: \(errorStr)")
            return (success:false,error:errorStr)
        }
        
        print("\(AlxAdmobBaseAdapter.TAG): token=\(token); appid=\(appid); sid=\(sid)")
        sdkInfo()
        AlxSdk.initializeSDK(token: token, sid: sid, appId: appid)
        AlxAdmobBaseAdapter.isInitialized = true
        
        
        if let debug,!debug.isEmpty {
            if debug.lowercased() == "true" {
                AlxSdk.setDebug(true)
            }else if debug.lowercased() == "false" {
                AlxSdk.setDebug(false)
            }
        }
        
        
        // 用户隐私合规设置
        // User Privacy Settings
        // MARK: - GDPR 同意处理 / GDPR Consent Handling
        let gdprFlag = UserDefaults.standard.integer(forKey: "IABTCF_gdprApplies")
        let gdprConsent = UserDefaults.standard.string(forKey: "IABTCF_TCString")
        // TCF v2 同意字符串处理 / TCF v2 consent string handling
        if gdprFlag == 1{
            AlxSdk.setGDPRConsent(true)
        }else  {
            AlxSdk.setGDPRConsent(false)
        }
        AlxSdk.setGDPRConsentMessage(gdprConsent ?? "")
        
        return (success:true,error:"ok")
    }
    
    
    
    private static func sdkInfo(){
        var data:[String:String] = [:]
        data["sdk_name"] = "Admob"
        data["sdk_version"] = string(for: MobileAds.shared.versionNumber)
        data["adapter_version"] = AlxAdmobMetaInfo.ADAPTER_VERSION
        AlxSdk.addExtraParameters(key:"alx_adapter",value:data)
    }
    
    public func error(code:Int,msg:String) -> NSError{
        return NSError(domain: "\(AlxAdmobBaseAdapter.TAG)", code: code, userInfo: [NSLocalizedDescriptionKey : msg])
    }
    
}
