import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'dart:async';
import 'package:flutter_naver_login/flutter_naver_login.dart';

class SocialAuthService {
  // 기존 카카오 로그인 메서드 (네이티브 SDK 사용)
  // Future<Map<String, dynamic>> signInWithKakaoNative() async {
  //   try {
  //     print('카카오 네이티브 로그인 시작');

  //     // 1. 카카오톡 설치 여부 확인
  //     bool isInstalled = await isKakaoTalkInstalled();
  //     print('카카오톡 설치 여부: $isInstalled');

  //     // 2. 로그인 시도
  //     OAuthToken token;
  //     if (isInstalled) {
  //       try {
  //         token = await UserApi.instance.loginWithKakaoTalk();
  //         print('카카오톡 앱으로 로그인 성공');
  //       } catch (e) {
  //         print('카카오톡 앱 로그인 실패, 계정으로 로그인 시도: $e');
  //         token = await UserApi.instance.loginWithKakaoAccount();
  //         print('카카오 계정으로 로그인 성공');
  //       }
  //     } else {
  //       token = await UserApi.instance.loginWithKakaoAccount();
  //       print('카카오 계정으로 로그인 성공');
  //     }

  //     // 3. 사용자 정보 요청
  //     User user = await UserApi.instance.me();
  //     print('카카오 사용자 정보 요청 성공: ${user.id}');

  //     return {
  //       'username': user.id.toString(),
  //       'nickname': user.kakaoAccount?.profile?.nickname ?? '사용자',
  //       'email': user.kakaoAccount?.email,
  //       'accessToken': token.accessToken,
  //       'name': user.kakaoAccount?.name,
  //       'birth':
  //           '${user.kakaoAccount?.birthyear ?? ''}-${user.kakaoAccount?.birthday?.substring(0, 2) ?? ''}-${user.kakaoAccount?.birthday?.substring(2, 4) ?? ''}',
  //       'gender': user.kakaoAccount?.gender?.name == 'female' ? false : true,
  //       'phone': user.kakaoAccount?.phoneNumber,
  //       'profileImage': user.kakaoAccount?.profile?.profileImageUrl ?? '',
  //       'login_type': 'kakao',
  //     };
  //   } catch (e) {
  //     print('❌ 카카오 로그인 오류: $e');
  //     throw Exception('카카오 로그인 실패: $e');
  //   }
  // }

  // 웹 기반 카카오 로그인 메서드 (웹뷰 사용)
  Future<Map<String, dynamic>> signInWithKakao() async {
    try {
      print('카카오 웹 로그인 시작');

      // 웹뷰를 통한 로그인 강제 사용
      OAuthToken token = await UserApi.instance.loginWithKakaoAccount();
      print('카카오 계정으로 로그인 성공 (웹뷰)');

      // 사용자 정보 요청
      User user = await UserApi.instance.me();
      print('카카오 사용자 정보 요청 성공: ${user.id}');

      return {
        'username': user.id.toString(),
        'email': user.kakaoAccount?.email ?? '',
        'phone': user.kakaoAccount?.phoneNumber ?? '',
        'accessToken': token.accessToken,
        'login_type': 'kakao',
      };
    } catch (e) {
      print('❌ 카카오 웹 로그인 오류: $e');
      throw Exception('카카오 웹 로그인 실패: $e');
    }
  }

  Future<void> signOutFromKakao() async {
    try {
      await UserApi.instance.logout();
      print('카카오 로그아웃 성공');
    } catch (e) {
      print('카카오 로그아웃 실패: $e');
      throw Exception('카카오 로그아웃 실패: $e');
    }
  }

  Future<Map<String, dynamic>> signInWithNaver() async {
    try {
      print('네이버 로그인 시작');

      // 플러터 3.29에서 빌드 실패하는 이유, 라이브러리 코드 수정
      // https://github.com/yoonjaepark/flutter_naver_login/pull/117/commits/0bcabac8dbd589e15e3bdd0db37b18fa42fe6802
      // 네이버 로그인 시도
      final result = await FlutterNaverLogin.logIn();
      print('네이버 로그인 상태: ${result.status}');

      if (result.status == NaverLoginStatus.loggedIn) {
        print('네이버 로그인 성공: ${result.account.id}');

        final accessToken = await FlutterNaverLogin.currentAccessToken;
        print('네이버 액세스 토큰 획득 성공');

        return {
          'username': result.account.id,
          'nickname': result.account.name,
          'email': result.account.email,
          'phone': result.account.mobile,
          'accessToken': accessToken.accessToken,
          'name': result.account.name,
          'birth': '${result.account.birthyear}-${result.account.birthday}',
          'gender': result.account.gender == 'M' ? true : false,
          'login_type': 'naver',
        };
      } else if (result.status == NaverLoginStatus.cancelledByUser) {
        print('네이버 로그인 사용자 취소');
        throw Exception('네이버 로그인이 취소되었습니다.');
      } else {
        print('네이버 로그인 실패');
        throw Exception('네이버 로그인 실패: 알 수 없는 오류');
      }
    } catch (e) {
      print('❌ 네이버 로그인 오류: $e');
      throw Exception('네이버 로그인 실패: $e');
    }
  }

  Future<void> signOutFromNaver() async {
    try {
      await FlutterNaverLogin.logOut();
      print('네이버 로그아웃 성공');
    } catch (e) {
      print('네이버 로그아웃 실패: $e');
      throw Exception('네이버 로그아웃 실패: $e');
    }
  }
}
