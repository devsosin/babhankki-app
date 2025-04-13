import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/models/signup_request.dart';
import '../core/models/profile.dart';

class AuthService {
  static const String baseUrl = 'http://13.125.166.80/api/v1';

  Future<SignupRequest> signUp({
    required String name,
    required String phoneNumber,
    required String birthDate,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'phoneNumber': phoneNumber,
        'birthDate': birthDate,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body);
      return SignupRequest(
        username: json['username'],
        password: json['password'],
        nickname: json['nickname'],
        loginType: json['loginType'],
        email: json['email'],
        phone: json['phone'],
      );
    } else {
      throw Exception('회원가입에 실패했습니다.');
    }
  }

  Future<bool> verifyPhone({
    required String phoneNumber,
    required String verificationCode,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/verify'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phoneNumber': phoneNumber,
        'verificationCode': verificationCode,
      }),
    );

    return response.statusCode == 200;
  }

  Future<String> requestVerificationCode(String phoneNumber) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/request-code'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phoneNumber': phoneNumber}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['message'];
    } else {
      throw Exception('인증번호 발송에 실패했습니다.');
    }
  }

  Future<Profile> getProfile(String accessToken) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return Profile.fromJson(json['data']);
    } else {
      throw Exception('프로필 조회에 실패했습니다.');
    }
  }
}
