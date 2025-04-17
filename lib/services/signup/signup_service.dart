import 'dart:convert';
import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/module/network/http_client.dart';
import 'dto/signup_request.dart';

final signupServiceProvider = Provider<SignupService>((ref) {
  return SignupService(client: ref.watch(httpClientProvider));
});

class SignupService {
  final Dio _clientProvider;

  SignupService({required Dio client}) : _clientProvider = client;

  Future<SignupRequest> signUp({
    required String name,
    required String phoneNumber,
    required String birthDate,
  }) async {
    final response = await _clientProvider.post(
      ApiConstants.signup,
      data: SignupRequest(
        username: name,
        password: phoneNumber,
        loginType: 'phone',
        phone: phoneNumber,
      ),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.data);
      return SignupRequest(
        username: json['username'],
        password: json['password'],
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
    final response = await _clientProvider.post(
      ApiConstants.verify,
      data: {
        'phoneNumber': phoneNumber,
        'verificationCode': verificationCode,
      },
    );

    return response.statusCode == 200;
  }

  Future<String> requestVerificationCode(String phoneNumber) async {
    final response = await _clientProvider.post(
      ApiConstants.requestCode,
      data: {
        'phoneNumber': phoneNumber,
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.data)['message'];
    } else {
      throw Exception('인증번호 발송에 실패했습니다.');
    }
  }
}
