import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/services/auth/dto/login_response.dart';
import 'package:babhankki_app/core/module/network/request_token_interceptor.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final Provider<AuthInterceptor> authInterceptorProvider =
    Provider<AuthInterceptor>(
  (ref) => AuthInterceptor(
    refreshTokenInterceptor: ref.watch(refreshTokenInterceptorProvider),
  ),
);

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required RefreshTokenInterceptor refreshTokenInterceptor,
  })  : _localStroageService = LocalStorage.getInstance(),
        _refreshTokenInterceptor = refreshTokenInterceptor;

  final Future<LocalStorage> _localStroageService;
  final RefreshTokenInterceptor _refreshTokenInterceptor;

  // http reuqest header에 Bearer accessToken 추가
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? accessToken =
        (await _localStroageService).getString(LocalStorage.KEY_AUTH_TOKEN);

    if (accessToken != null) {
      options.headers['Authorization'] = accessToken;
    }

    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    // 로그인 uri인 경우 쿠키 저장
    if (response.requestOptions.path == ApiConstants.login) {
      final cookies = response.headers['set-cookie'];
      if (cookies != null) {
        Map<String, String> cookieMap = {};

        for (final cookie in cookies) {
          final keyValue = cookie.split(';')[0].split('=');
          cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
        }
        Cookie cookie = Cookie.fromJson(cookieMap);

        (await _localStroageService)
            .setString(LocalStorage.KEY_AUTH_TOKEN, cookie.authorization);
        (await _localStroageService)
            .setString(LocalStorage.KEY_REFRESH_TOKEN, cookie.refresh);
      }
    }

    super.onResponse(response, handler);
  }

  /// 토큰 갱신 로직
  /// 1. 401 에러(토큰에러)인지 확인
  /// 2. 로컬에 있는 refresh token으로 토큰 갱신 시도
  /// 3. 갱신에 성공한다면, 갱신받은 토큰으로 refetch
  /// 4. 갱신에 실패한다면, 로컬에 있는 토큰 전부 삭제하고 logout
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final Dio dio = Dio()
        ..options = BaseOptions(
          baseUrl: err.requestOptions.baseUrl,
          connectTimeout: const Duration(milliseconds: 5000),
          receiveTimeout: const Duration(milliseconds: 3000),
          contentType: Headers.jsonContentType,
        )
        ..interceptors.addAll(
          <Interceptor>[
            _refreshTokenInterceptor,
          ],
        );

      final String? oldRefreshToken = (await _localStroageService)
          .getString(LocalStorage.KEY_REFRESH_TOKEN);

      try {
        await dio.post(
          '${err.requestOptions.baseUrl}/auth/refresh',
          options: Options(
            headers: <String, String>{
              'refresh': oldRefreshToken ?? '',
            },
          ),
        );

        handler.resolve(
          await dio.fetch(err.requestOptions),
        );

        dio.close();
      } on DioException catch (e) {
        super.onError(e, handler);
      }

      return;
    }

    super.onError(err, handler);
  }
}
