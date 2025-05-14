import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/auth_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final httpClientProvider = Provider<Dio>((ref) {
  return BabHanKkiHttpClient(
    baseUrl: ApiConstants.baseUrl,
  ).dio
    ..interceptors.addAll(<Interceptor>[
      ref.watch(authInterceptorProvider),
    ]);
});

class BabHanKkiHttpClient {
  final String baseUrl;

  BabHanKkiHttpClient({
    required this.baseUrl,
  }) {
    _dio = Dio()
      ..options = BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        contentType: Headers.jsonContentType,
        validateStatus: (status) =>
            status != null && status >= 200 && status < 300,
      );
  }

  late final Dio _dio;

  Dio get dio => _dio;
}
