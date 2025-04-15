import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/auth/signup_request.dart';
import '../models/auth/signup_response.dart';

class AuthService {
  final http.Client _client;

  AuthService({http.Client? client}) : _client = client ?? http.Client();

  Future<SignupResponse> login(SignupRequest request) async {
    try {
      final response = await _client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.login}'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final cookies = response.headers['set-cookie'];

        Map<String, String> cookieMap = {};
        for (final cookie in cookies!.split(',')) {
          final keyValue = cookie.split(';')[0].split('=');
          cookieMap[keyValue[0].toLowerCase()] = keyValue[1];
        }

        Cookie cookie = Cookie.fromJson(cookieMap);

        return SignupResponse(
          cookie: cookie,
          message: json.decode(response.body)['message'],
          isSignup: json.decode(response.body)['is_signup'],
        );
      } else if (response.statusCode == 400) {
        throw Exception(response.body);
      } else if (response.statusCode == 500) {
        throw Exception('Unexpected error');
      } else {
        throw Exception('Failed to signup');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }
}
