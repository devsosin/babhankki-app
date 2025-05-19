import 'package:freezed_annotation/freezed_annotation.dart';

part 'secret_request.freezed.dart';
part 'secret_request.g.dart';

@freezed
class SecretHeartRequest with _$SecretHeartRequest {
  const factory SecretHeartRequest({
    required int targetId,
    required String reason,
    required String appeal,
  }) = _SecretHeartRequest;

  factory SecretHeartRequest.fromJson(Map<String, dynamic> json) =>
      _$SecretHeartRequestFromJson(json);
}
