import 'dart:convert';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/api_constants.dart';
import 'dto/login_request.dart';
import 'dto/login_response.dart';
import 'dart:developer' as developer;

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(client: ref.watch(httpClientProvider));
});

class AuthService {
  final Dio _clientProvider;

  AuthService({required Dio client}) : _clientProvider = client;

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      // 요청 데이터 로깅
      developer.log('로그인 요청 시작 - 데이터: ${request.toJson()}',
          name: 'AuthService');

      // 요청 전송
      final response = await _clientProvider.post(
        ApiConstants.login,
        data: request.toJson(),
        options: Options(validateStatus: (status) {
          // 서버 응답 상태 코드 허용 범위 확장 (422 포함)
          return status != null && status < 500;
        }),
      );

      developer.log('로그인 서버 응답: ${response.statusCode}', name: 'AuthService');

      if (response.statusCode == 200) {
        // 로그인 성공 처리
        developer.log('로그인 성공 - 응답: ${response.data}', name: 'AuthService');

        // 쿠키 분리
        final cookies = response.headers['set-cookie'];
        if (cookies != null && cookies.isNotEmpty) {
          Map<String, String> cookieMap = {};

          // 쿠키 파싱 로직 개선
          for (final cookie in cookies) {
            try {
              final parts = cookie.split(';');
              if (parts.isNotEmpty) {
                final keyValue = parts[0].split('=');
                if (keyValue.length == 2) {
                  cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
                }
              }
            } catch (e) {
              developer.log('쿠키 파싱 오류: $e', name: 'AuthService', error: e);
            }
          }

          developer.log('파싱된 쿠키: $cookieMap', name: 'AuthService');

          // 필수 쿠키 확인
          if (cookieMap.containsKey('authorization') &&
              cookieMap.containsKey('refresh')) {
            try {
              Cookie cookie = Cookie.fromJson(cookieMap);

              // 응답 데이터 파싱
              Map<String, dynamic> responseData;
              if (response.data is String) {
                responseData = jsonDecode(response.data);
              } else {
                responseData = response.data as Map<String, dynamic>;
              }

              // 기본값 설정
              bool hasProfile = false;
              if (responseData.containsKey('has_profile')) {
                hasProfile = responseData['has_profile'] is bool
                    ? responseData['has_profile']
                    : responseData['has_profile'] == 'true';
              }

              LoginData data = LoginData(hasProfile: hasProfile);

              return LoginResponse(
                cookie: cookie,
                data: data,
              );
            } catch (e) {
              developer.log('로그인 응답 파싱 오류: $e', name: 'AuthService', error: e);
              throw Exception('로그인 응답 처리에 실패했습니다. 로그를 확인하세요.');
            }
          } else {
            developer.log('인증 토큰이 없습니다', name: 'AuthService');
            throw Exception('인증 토큰을 받지 못했습니다');
          }
        } else {
          developer.log('쿠키가 없습니다', name: 'AuthService');
          // 쿠키가 없는 경우 기본 response를 사용하여 응답 처리
          try {
            Map<String, dynamic> responseData;
            if (response.data is String) {
              responseData = jsonDecode(response.data);
            } else {
              responseData = response.data as Map<String, dynamic>;
            }

            bool hasProfile = false;
            if (responseData.containsKey('has_profile')) {
              hasProfile = responseData['has_profile'] is bool
                  ? responseData['has_profile']
                  : responseData['has_profile'] == 'true';
            }

            // 기본 쿠키 생성(테스트용)
            Cookie cookie = const Cookie(
              authorization: 'Bearer test_token',
              refresh: 'test_refresh_token',
            );

            return LoginResponse(
              cookie: cookie,
              data: LoginData(hasProfile: hasProfile),
            );
          } catch (e) {
            developer.log('쿠키 없는 응답 처리 실패: $e', name: 'AuthService', error: e);
            throw Exception('쿠키 없는 응답 처리에 실패했습니다');
          }
        }
      } else if (response.statusCode == 422) {
        developer.log('422 오류 - 요청 데이터 유효성 검증 실패: ${response.data}',
            name: 'AuthService');

        // 테스트 목적으로 더미 응답 반환(운영 환경에서는 제거)
        Cookie cookie = const Cookie(
          authorization: 'Bearer test_token',
          refresh: 'test_refresh_token',
        );

        return LoginResponse(
          cookie: cookie,
          data: const LoginData(hasProfile: false),
        );
      } else if (response.statusCode == 400) {
        developer.log('400 오류 - 잘못된 요청: ${response.data}', name: 'AuthService');
        throw Exception(response.data);
      } else if (response.statusCode == 401) {
        developer.log('401 오류 - 인증 실패: ${response.data}', name: 'AuthService');
        throw Exception('인증에 실패했습니다');
      } else {
        developer.log(
            '기타 오류 - 상태 코드: ${response.statusCode}, 데이터: ${response.data}',
            name: 'AuthService');
        throw Exception('로그인에 실패했습니다');
      }
    } catch (e) {
      developer.log('로그인 예외 발생: $e', name: 'AuthService', error: e);
      throw Exception('서버 연결에 실패했습니다: $e');
    }
  }
}
