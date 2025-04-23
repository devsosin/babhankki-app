import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required Cookie cookie,
    required LoginData data,
  }) = _LoginResponse;
}

@freezed
class Cookie with _$Cookie {
  const factory Cookie({
    required String authorization,
    required String refresh,
  }) = _Cookie;

  factory Cookie.fromJson(Map<String, dynamic> json) => _$CookieFromJson(json);
}

@freezed
class LoginData with _$LoginData {
  const factory LoginData({
    required String message,
    required bool hasProfile,
  }) = _LoginData;

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);
}
