import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'dart:async';
import 'package:naver_login_sdk/naver_login_sdk.dart';
import 'dart:io';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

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
      print('카카오 로그인 시작');

      OAuthToken token;

      // iOS와 Android에 따라 다른 로그인 방식 사용
      if (Platform.isIOS) {
        print('iOS에서 카카오 계정으로 로그인 시도');
        token = await UserApi.instance.loginWithKakaoAccount();
      } else {
        // Android에서는 설치 여부에 따라 다른 방식 사용
        bool isInstalled = await isKakaoTalkInstalled();
        print('카카오톡 설치 여부: $isInstalled');

        if (isInstalled) {
          try {
            print('카카오톡 앱으로 로그인 시도');
            token = await UserApi.instance.loginWithKakaoTalk();
            print('카카오톡 앱으로 로그인 성공');
          } catch (e) {
            print('카카오톡 앱 로그인 실패, 계정으로 로그인 시도: $e');
            token = await UserApi.instance.loginWithKakaoAccount();
            print('카카오 계정으로 로그인 성공');
          }
        } else {
          print('카카오톡 미설치, 계정으로 로그인 시도');
          token = await UserApi.instance.loginWithKakaoAccount();
          print('카카오 계정으로 로그인 성공');
        }
      }

      // 사용자 정보 요청
      User user = await UserApi.instance.me();
      print('카카오 사용자 정보 요청 성공: ${user.id}');

      // 개발 모드: 사용자 정보를 반환한 후 자동으로 로그아웃 (선택적)
      // 주석 처리를 해제하면 매번 로그인을 처음부터 할 수 있음
      // Future.delayed(Duration(seconds: 1), () async {
      //   try {
      //     await signOutFromKakao();
      //     print('개발 모드: 카카오 자동 로그아웃 완료');
      //   } catch (e) {
      //     print('개발 모드: 카카오 자동 로그아웃 실패: $e');
      //   }
      // });

      return {
        'username': user.id.toString(),
        'email': user.kakaoAccount?.email ?? '',
        'phone': user.kakaoAccount?.phoneNumber ?? '',
        'accessToken': token.accessToken,
        'login_type': 'kakao',
      };
    } catch (e) {
      print('❌ 카카오 로그인 오류: $e');
      throw Exception('카카오 로그인 실패: $e');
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
      developer.log('네이버 로그인 시작', name: 'SocialAuthService');

      final completer = Completer<Map<String, dynamic>>();

      NaverLoginSDK.authenticate(
          callback: OAuthLoginCallback(onSuccess: () async {
        developer.log('네이버 로그인 성공', name: 'SocialAuthService');

        final accessToken = await NaverLoginSDK.getAccessToken();
        final tokenType = await NaverLoginSDK.getTokenType();

        developer.log('네이버 액세스 토큰: $accessToken', name: 'SocialAuthService');

        try {
          // 네이버 API를 사용하여 사용자 정보 가져오기
          final response = await http.get(
            Uri.parse('https://openapi.naver.com/v1/nid/me'),
            headers: {
              'Authorization': '$tokenType $accessToken',
            },
          );

          developer.log('네이버 프로필 API 응답: ${response.statusCode}',
              name: 'SocialAuthService');

          if (response.statusCode == 200) {
            final Map<String, dynamic> profileData = jsonDecode(response.body);
            developer.log('네이버 프로필 데이터: $profileData',
                name: 'SocialAuthService');

            if (profileData['resultcode'] == '00' &&
                profileData['message'] == 'success') {
              final userData = profileData['response'];

              // 개발 모드: 사용자 정보를 반환한 후 자동으로 로그아웃 (선택적)
              // 주석 처리를 해제하면 매번 로그인을 처음부터 할 수 있음
              // Future.delayed(Duration(seconds: 1), () async {
              //   try {
              //     await signOutFromNaver();
              //     developer.log('개발 모드: 네이버 자동 로그아웃 완료', name: 'SocialAuthService');
              //   } catch (e) {
              //     developer.log('개발 모드: 네이버 자동 로그아웃 실패: $e', name: 'SocialAuthService', error: e);
              //   }
              // });

              completer.complete({
                'accessToken': accessToken,
                'tokenType': tokenType,
                'login_type': 'naver',
                'username': userData['id'] ?? '',
                'email': userData['email'] ?? '',
                'name': userData['name'] ?? '',
                'phone': userData['mobile'] ?? '',
                'gender': userData['gender'] == 'F' ? false : true,
                'birth': '${userData['birthyear']}-${userData['birthday']}',
                'profileImage': userData['profile_image'] ?? '',
              });
            } else {
              developer.log('네이버 프로필 조회 실패: ${profileData['message']}',
                  name: 'SocialAuthService');

              // 프로필 조회 실패시에도 기본 정보라도 전달
              completer.complete({
                'accessToken': accessToken,
                'tokenType': tokenType,
                'login_type': 'naver',
              });
            }
          } else {
            developer.log('네이버 프로필 API 오류: ${response.statusCode}',
                name: 'SocialAuthService');

            // API 호출 실패시에도 기본 정보라도 전달
            completer.complete({
              'accessToken': accessToken,
              'tokenType': tokenType,
              'login_type': 'naver',
            });
          }
        } catch (profileError) {
          developer.log('네이버 프로필 조회 오류: $profileError',
              name: 'SocialAuthService', error: profileError);

          // 프로필 조회 오류시에도 기본 정보라도 전달
          completer.complete({
            'accessToken': accessToken,
            'tokenType': tokenType,
            'login_type': 'naver',
          });
        }
      }, onFailure: (httpStatus, message) {
        developer.log('네이버 로그인 실패: $httpStatus, $message',
            name: 'SocialAuthService', error: message);
        completer.completeError(Exception('네이버 로그인 실패: $message'));
      }, onError: (errorCode, message) {
        developer.log('네이버 로그인 오류: $errorCode, $message',
            name: 'SocialAuthService', error: message);

        if (message == 'naverapp_not_installed') {
          developer.log('네이버 앱이 설치되어 있지 않습니다', name: 'SocialAuthService');
        }

        completer.completeError(Exception('네이버 로그인 오류: $message'));
      }));

      return completer.future;
    } catch (e) {
      developer.log('❌ 네이버 로그인 예외 발생: $e', name: 'SocialAuthService', error: e);
      throw Exception('네이버 로그인 실패: $e');
    }
  }

  Future<void> signOutFromNaver() async {
    try {
      NaverLoginSDK.logout();
      developer.log('네이버 로그아웃 성공', name: 'SocialAuthService');
    } catch (e) {
      developer.log('네이버 로그아웃 실패: $e', name: 'SocialAuthService', error: e);
      throw Exception('네이버 로그아웃 실패: $e');
    }
  }
}
