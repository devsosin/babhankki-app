import 'dart:convert';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/api_constants.dart';
import 'dto/login_request.dart';
import 'dto/login_response.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(client: ref.watch(httpClientProvider));
});

class AuthService {
  final Dio _clientProvider;

  AuthService({required Dio client}) : _clientProvider = client;

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _clientProvider.post(
        ApiConstants.login,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        // 쿠키 분리
        final cookies = response.headers['set-cookie'];

        Map<String, String> cookieMap = {};
        for (final cookie in cookies!) {
          final keyValue = cookie.split(';')[0].split('=');
          cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
        }

        Cookie cookie = Cookie.fromJson(cookieMap);
        LoginData data = LoginData.fromJson(jsonDecode(response.data));

        return LoginResponse(
          cookie: cookie,
          data: data,
        );
      } else if (response.statusCode == 400) {
        throw Exception(response.data);
      } else if (response.statusCode == 500) {
        throw Exception('Unexpected error');
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }
}
