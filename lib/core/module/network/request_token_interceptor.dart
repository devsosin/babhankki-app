import 'package:babhankki_app/services/auth/dto/login_response.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';

final Provider<RefreshTokenInterceptor> refreshTokenInterceptorProvider =
    Provider<RefreshTokenInterceptor>((ref) => RefreshTokenInterceptor(
        // signOut: ref.read(signOutHandlerProvider).signOut,
        ));

class RefreshTokenInterceptor extends QueuedInterceptor {
  RefreshTokenInterceptor() : _localStroageService = LocalStorage.getInstance();
  // _signOut = signOut;
  final Future<LocalStorage> _localStroageService;
  // final Future<void> Function() _signOut;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_getIsRefreshRequest(options)) {
      final String? accessToken =
          (await _localStroageService).getString('authorization');

      if (accessToken != null) {
        options.headers['Authorization'] = accessToken;
      }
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
      final cookies = response.headers['set-cookie'];

      print('쿠키 : $cookies');

      if (cookies != null) {
        Map<String, String> cookieMap = {};
        for (final cookie in cookies) {
          final keyValue = cookie.split(';')[0].split('=');
          cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
        }
        Cookie cookie = Cookie.fromJson(cookieMap);

        (await _localStroageService)
            .setString('authorization', cookie.authorization);
        (await _localStroageService).setString('refresh', cookie.refresh);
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
      print('리프레쉬 에러 발생 : ${err.response?.data}');

      (await _localStroageService).remove('authorization');
      (await _localStroageService).remove('refresh');
    }
    super.onError(err, handler);
  }

  bool _getIsRefreshRequest(RequestOptions requestOptions) =>
      requestOptions.path == '${requestOptions.baseUrl}/auth/refresh';
}
