import Flutter
import UIKit
import NaverThirdPartyLogin

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    // 네이버 로그인 SDK 초기화
    NaverThirdPartyLoginConnection.getSharedInstance().isNaverAppOauthEnable = true
    NaverThirdPartyLoginConnection.getSharedInstance().isInAppOauthEnable = true
    
    print("네이버 로그인 SDK 초기화 완료")
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  // URL 스키마로 앱이 호출되었을 때 처리
  override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
    print("URL 스키마 호출: \(url)")
    
    // 네이버 로그인 처리
    if url.scheme == "babhankkiapp" {
      let result = NaverThirdPartyLoginConnection.getSharedInstance().application(app, open: url, options: options)
      print("네이버 로그인 URL 처리 결과: \(result)")
      if result {
        return result
      }
    }
    
    return super.application(app, open: url, options: options)
  }
}
