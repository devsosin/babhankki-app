import 'package:babhankki_app/models/profile/profile.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_response.freezed.dart';
part 'profile_response.g.dart';

@freezed
class ProfileResponse with _$ProfileResponse {
  const factory ProfileResponse({
    required ProfileData data,
  }) = _ProfileResponse;

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}

extension ProfileResponseExtension on ProfileResponse {
  Profile toProfile() => Profile(
        userId: data.userId,
        nickname: data.nickname,
        regions: data.regions,
        imageKey: data.imageKey,
        proofKey: data.proofKey,
        mbti: data.mbti,
        score: data.score,
      );
}

@freezed
class ProfileData with _$ProfileData {
  const factory ProfileData({
    required int userId,
    required String nickname,
    required String regions,
    String? imageKey,
    required String proofKey,
    required String mbti,
    required int score,
  }) = _ProfileData;

  factory ProfileData.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataFromJson(json);
}
