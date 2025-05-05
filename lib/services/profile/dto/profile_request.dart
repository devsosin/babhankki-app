import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_request.freezed.dart';
part 'profile_request.g.dart';

@freezed
class ProfileRequest with _$ProfileRequest {
  const factory ProfileRequest({
    required String nickname,
    required String regions,
    required String mbti,
    @JsonKey(name: 'proof_key') required String proofKey,
  }) = _ProfileRequest;

  factory ProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$ProfileRequestFromJson(json);
}
