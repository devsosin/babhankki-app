import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:babhankki_app/globals/config/theme/app_theme.dart';
import 'package:babhankki_app/globals/config/routes/app_router.dart';
import 'package:babhankki_app/globals/config/locale/app_locale.dart';
import 'package:babhankki_app/globals/settings/presentation/cubit/theme_cubit.dart';
import 'package:babhankki_app/globals/settings/presentation/cubit/locale_cubit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'core/storage/local_storage.dart';
import 'screens/login_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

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
    dotenv.env['NAVER_CLIENT_ID'] = '_YJrutn0v1mdwhxoIvQc';
    dotenv.env['NAVER_CLIENT_SECRET'] = 'lwrW_Ew43o';
    dotenv.env['NAVER_CLIENT_NAME'] = 'babhankki_app';
    dotenv.env['SERVER_BASE_URL'] = 'http://13.125.166.80/api/v1';
    dotenv.env['KAKAO_APP_KEY'] = '61695bab91b39046a5f416abaf0f2e6a';
    print('⚠️ 기본 환경 변수 설정 완료');
  }

  // 카카오 SDK 초기화
  try {
    // 1. 앱 키 가져오기
    String? kakaoAppKey = dotenv.env['KAKAO_APP_KEY'];
    if (kakaoAppKey == null || kakaoAppKey.isEmpty) {
      print('⚠️ 경고: 환경 변수에서 카카오 앱 키를 찾을 수 없습니다.');
      // Info.plist에서 설정된 앱 키 사용
      kakaoAppKey = '61695bab91b39046a5f416abaf0f2e6a';
      print('⚠️ 하드코딩된 카카오 앱 키를 사용합니다: $kakaoAppKey');
    }

    // 2. SDK 초기화
    KakaoSdk.init(nativeAppKey: kakaoAppKey);
    print('✅ 카카오 SDK 초기화 완료');

    // 3. 초기화 검증
    try {
      bool installed = await isKakaoTalkInstalled();
      print('✅ 카카오톡 설치 여부 확인 성공: $installed');
    } catch (e) {
      print('⚠️ 카카오톡 설치 여부 확인 실패 (초기화 문제 가능성): $e');
    }
  } catch (e) {
    print('❌ 카카오 SDK 초기화 실패: $e');
  }

  // 로컬스토리지 초기화
  await LocalStorage.getInstance();

  runApp(ProviderScope(
    child: EasyLocalization(
      supportedLocales: const [
        Locale('ko', 'KR'),
        Locale('en', 'US'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('ko', 'KR'),
      child: const MyApp(),
    ),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '밥한끼',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: AppRouter.router,
    );
  }
}
