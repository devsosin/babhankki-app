import 'package:freezed_annotation/freezed_annotation.dart';

part 'secret_response.freezed.dart';
part 'secret_response.g.dart';

@freezed
class SecretResponse with _$SecretResponse {
  const factory SecretResponse({
    required SecretData data,
  }) = _SecretResponse;

  factory SecretResponse.fromJson(Map<String, dynamic> json) =>
      _$SecretResponseFromJson(json);
}

@freezed
class SecretData with _$SecretData {
  const factory SecretData({
    required int secretId,
    required int contentId,
    required String question,
  }) = _SecretData;

  factory SecretData.fromJson(Map<String, dynamic> json) =>
      _$SecretDataFromJson(json);
}
