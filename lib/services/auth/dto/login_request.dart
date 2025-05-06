import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.freezed.dart';
part 'login_request.g.dart';

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest(
      {required String username,
      required String password,
      required String loginType,
      String? email,
      String? phone,
      String? name,
      String? birth,
      bool? gender,
      String? accessToken}) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}
