import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthService {
  static const String baseUrl = 'http://13.125.166.80/api/v1';

  Future<User> signUp({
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
      return User.fromJson(jsonDecode(response.body));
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
}
