import 'package:babhankki_app/models/profile/profile.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_response.freezed.dart';
part 'profile_response.g.dart';

@freezed
class ProfileResponse with _$ProfileResponse {
  const factory ProfileResponse({
    @JsonKey(name: 'user_id') required int userId,
    required String nickname,
    required String regions,
    @JsonKey(name: 'image_key') required String imageKey,
    @JsonKey(name: 'proof_key') required String proofKey,
    required String mbti,
    required int score,
  }) = _ProfileResponse;

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}

extension ProfileResponseExtension on ProfileResponse {
  Profile toProfile() => Profile(
        userId: userId,
        nickname: nickname,
        regions: regions,
        imageKey: imageKey,
        proofKey: proofKey,
        mbti: mbti,
        score: score,
      );
}
