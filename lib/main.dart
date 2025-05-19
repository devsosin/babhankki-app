import 'package:babhankki_app/core/providers/app_settings_provider.dart';
import 'package:babhankki_app/globals/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:babhankki_app/globals/config/routes/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'package:naver_login_sdk/naver_login_sdk.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/storage/local_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// 앱 설정 상태를 전역으로 관리하기 위한 변수
class AppRestartManager {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static final appStateKey = GlobalKey<_RestartableAppState>();
  static int refreshCounter = 0;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // SharedPreferences 초기화
  final sharedPreferences = await SharedPreferences.getInstance();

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
      overrides: [
        // SharedPreferences 프로바이더 오버라이드
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: EasyLocalization(
        supportedLocales: const [Locale('ko', 'KR'), Locale('en', 'US')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ko', 'KR'),
        child: const RestartableApp(),
      ),
    ),
  );
}

// 앱을 재시작 가능하게 하는 Wrapper 위젯
class RestartableApp extends ConsumerStatefulWidget {
  const RestartableApp({Key? key}) : super(key: key);

  @override
  _RestartableAppState createState() => _RestartableAppState();
}

class _RestartableAppState extends ConsumerState<RestartableApp> {
  Key _key = UniqueKey();

  void restartApp() {
    setState(() {
      // 키를 새로운 값으로 변경하여 위젯 트리를 재구성
      _key = UniqueKey();
      // 카운터 증가 (디버깅용)
      AppRestartManager.refreshCounter++;
      print('앱 재시작: ${AppRestartManager.refreshCounter}회');
    });
  }

  @override
  Widget build(BuildContext context) {
    // ref를 통해 앱 설정 변경 감지
    ref.listen(appSettingsProvider, (previous, next) {
      if (previous != null &&
          (previous.isDarkMode != next.isDarkMode ||
              previous.isEnglish != next.isEnglish)) {
        print('설정 변경 감지: 다크모드=${next.isDarkMode}, 영어=${next.isEnglish}');

        // 언어 변경 시 locale 변경
        if (previous.isEnglish != next.isEnglish) {
          final newLocale = next.isEnglish
              ? const Locale('en', 'US')
              : const Locale('ko', 'KR');
          context.setLocale(newLocale);
          print('언어 설정 변경 완료: ${next.isEnglish ? "영어" : "한글"}');
        }

        // 앱 전체 재시작 (약간의 지연을 두어 언어 변경이 먼저 처리되도록 함)
        Future.delayed(const Duration(milliseconds: 50), () {
          restartApp();
        });
      }
    });

    return KeyedSubtree(
      key: _key,
      child: const MyApp(),
    );
  }
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 앱 설정 상태 및 테마 모드 읽기
    final appSettings = ref.watch(appSettingsProvider);
    final themeMode = ref.watch(themeModeProvider);

    print(
        '앱 설정 상태: 다크모드=${appSettings.isDarkMode}, 영어=${appSettings.isEnglish}');
    print('현재 언어: ${context.locale.languageCode}');
    print('현재 테마 모드: $themeMode');

    return MaterialApp.router(
      title: '밥한끼',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: AppRouter.router,
    );
  }
}
