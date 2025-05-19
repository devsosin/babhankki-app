import 'package:babhankki_app/services/auth/dto/login_response.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;

final Provider<RefreshTokenInterceptor> refreshTokenInterceptorProvider =
    Provider<RefreshTokenInterceptor>((ref) => RefreshTokenInterceptor(
        // signOut: ref.read(signOutHandlerProvider).signOut,
        ));

class RefreshTokenInterceptor extends QueuedInterceptor {
  RefreshTokenInterceptor() : _localStroageService = LocalStorage.getInstance();
  // _signOut = signOut;
  final Future<LocalStorage> _localStroageService;
  // final Future<void> Function() _signOut;

  // 테스트 모드 설정 (실제 서비스에서는 false로 변경)
  final bool _testMode = true;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_getIsRefreshRequest(options)) {
      final String? accessToken =
          (await _localStroageService).getString(LocalStorage.KEY_AUTH_TOKEN);

      if (accessToken != null) {
        options.headers['Authorization'] = accessToken;
        developer.log('요청 헤더에 토큰 추가: ${options.path}',
            name: 'TokenInterceptor');
      } else {
        developer.log('토큰 없음 - 인증 없이 요청: ${options.path}',
            name: 'TokenInterceptor');
      }
    } else {
      developer.log('토큰 갱신 요청: ${options.path}', name: 'TokenInterceptor');
    }

    super.onRequest(options, handler);
  }

  // 응답 후 받아온 토큰을 로컬에 저장
  @override
  Future<void> onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) async {
    if (_getIsRefreshRequest(response.requestOptions)) {
      developer.log('토큰 갱신 응답: ${response.statusCode}',
          name: 'TokenInterceptor');

      final cookies = response.headers['set-cookie'];

      if (cookies != null && cookies.isNotEmpty) {
        try {
          Map<String, String> cookieMap = {};
          for (final cookie in cookies) {
            final parts = cookie.split(';');
            if (parts.isNotEmpty) {
              final keyValue = parts[0].split('=');
              if (keyValue.length == 2) {
                cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
              }
            }
          }

          if (cookieMap.containsKey('authorization') &&
              cookieMap.containsKey('refresh')) {
            Cookie cookie = Cookie.fromJson(cookieMap);

            (await _localStroageService)
                .setString(LocalStorage.KEY_AUTH_TOKEN, cookie.authorization);
            (await _localStroageService)
                .setString(LocalStorage.KEY_REFRESH_TOKEN, cookie.refresh);

            developer.log('토큰 갱신 성공', name: 'TokenInterceptor');
          } else {
            developer.log('토큰 갱신 응답에 필요한 쿠키가 없습니다', name: 'TokenInterceptor');
          }
        } catch (e) {
          developer.log('토큰 갱신 쿠키 처리 오류: $e',
              name: 'TokenInterceptor', error: e);
        }
      } else {
        developer.log('토큰 갱신 응답에 쿠키가 없습니다', name: 'TokenInterceptor');
      }
    }

    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    // 재발급하려 하였으나 또다시 401에러가 발생하는 경우
    // refresh token이 만료되었음으로 자동 로그아웃 처리
    if (err.response?.statusCode == 401) {
      // _signOut();
      developer.log('리프레쉬 에러 발생: ${err.response?.data}',
          name: 'TokenInterceptor');

      if (_testMode) {
        // 테스트 모드에서는 테스트 토큰 설정
        developer.log('테스트 모드: 테스트 토큰 설정', name: 'TokenInterceptor');
        (await _localStroageService)
            .setString(LocalStorage.KEY_AUTH_TOKEN, 'Bearer test_token');
        (await _localStroageService)
            .setString(LocalStorage.KEY_REFRESH_TOKEN, 'test_refresh_token');
      } else {
        // 실제 서비스에서는 토큰 제거
        (await _localStroageService).remove(LocalStorage.KEY_AUTH_TOKEN);
        (await _localStroageService).remove(LocalStorage.KEY_REFRESH_TOKEN);
      }
    } else {
      developer.log(
          'API 오류: ${err.response?.statusCode} - ${err.response?.data}',
          name: 'TokenInterceptor');
    }
    super.onError(err, handler);
  }

  bool _getIsRefreshRequest(RequestOptions requestOptions) =>
      requestOptions.path == '${requestOptions.baseUrl}/auth/refresh';
}
