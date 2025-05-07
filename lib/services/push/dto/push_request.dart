import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_request.freezed.dart';
part 'push_request.g.dart';

@freezed
class PushTokenRequest with _$PushTokenRequest {
  const factory PushTokenRequest({
    required String token,
    required String deviceId,
  }) = _PushTokenRequest;

  factory PushTokenRequest.fromJson(Map<String, dynamic> json) =>
      _$PushTokenRequestFromJson(json);
}
