import 'package:babhankki_app/globals/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:babhankki_app/globals/config/routes/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'package:naver_login_sdk/naver_login_sdk.dart';
import 'core/storage/local_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // 환경 변수 로드
  try {
    await dotenv.load(fileName: ".env");
    print('✅ 환경 변수 로드 성공');
  } catch (e) {
    print("⚠️ 환경 변수 로드 실패: $e");
    // 기본값 설정
    dotenv.env['NAVER_CLIENT_ID'] = 'XequLQYaxiA4kOgCoXJc';
    dotenv.env['NAVER_CLIENT_SECRET'] = 'rbV79pdcRj';
    dotenv.env['NAVER_CLIENT_NAME'] = '밥한끼';
    dotenv.env['SERVER_BASE_URL'] = 'http://13.125.166.80/api/v1';
    dotenv.env['KAKAO_APP_KEY'] = '61695bab91b39046a5f416abaf0f2e6a';
    print('⚠️ 기본 환경 변수 설정 완료');
  }

  // 카카오 SDK 초기화
  KakaoSdk.init(
    nativeAppKey: dotenv.env['KAKAO_APP_KEY'],
  );

  // 네이버 SDK 초기화
  NaverLoginSDK.initialize(
    clientId: dotenv.env['NAVER_CLIENT_ID'] ?? '',
    clientSecret: dotenv.env['NAVER_CLIENT_SECRET'] ?? '',
    clientName: dotenv.env['NAVER_CLIENT_NAME'] ?? '',
    urlScheme: 'babhankkiapp', // iOS URL 스키마
  );
  // 파이어베이스 초기화
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await LocalStorage.getInstance();

  // 개발 모드에서 토큰 초기화 (앱 시작 시마다 로그인 화면을 보여주기 위함)
  // 로컬 스토리지 초기화

  final localStorage = await LocalStorage.getInstance();

  // 로그인 상태 확인
  final isLoggedIn = localStorage.isLoggedIn();
  print('로그인 상태: ${isLoggedIn ? "로그인됨" : "로그인 필요"}');

  // 개발 모드에서만 사용 (자동 로그인 비활성화) - 배포 시 주석 처리
  // await localStorage.clearLoginInfo();
  // print('✅ 개발 모드: 로그인 정보가 초기화되었습니다');

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('ko', 'KR')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ko', 'KR'),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '밥한끼',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: AppRouter.router,
    );
  }
}
