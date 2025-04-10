import 'package:freezed_annotation/freezed_annotation.dart';

class SignupRequest {
  final String username;
  final String password;
  final String nickname;
  final String loginType;
  final String? email;
  final String? phone;

  const SignupRequest({
    required this.username,
    required this.password,
    required this.nickname,
    required this.loginType,
    this.email,
    this.phone,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'nickname': nickname,
        'loginType': loginType,
        if (email != null) 'email': email,
        if (phone != null) 'phone': phone,
      };
}
