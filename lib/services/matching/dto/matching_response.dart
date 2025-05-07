import 'package:freezed_annotation/freezed_annotation.dart';

part 'matching_response.freezed.dart';
part 'matching_response.g.dart';

@freezed
class MatchingResponse with _$MatchingResponse {
  const factory MatchingResponse({
    required MatchingData data,
    String? message,
    String? timestamp,
  }) = _MatchingResponse;

  factory MatchingResponse.fromJson(Map<String, dynamic> json) =>
      _$MatchingResponseFromJson(json);
}

@freezed
class MatchingData with _$MatchingData {
  const factory MatchingData({
    required List<Matching> matchings,
  }) = _MatchingData;

  factory MatchingData.fromJson(Map<String, dynamic> json) =>
      _$MatchingDataFromJson(json);
}

@freezed
class MatchingDetailResponse with _$MatchingDetailResponse {
  const factory MatchingDetailResponse({
    @JsonKey(name: 'data') required Matching matching,
  }) = _MatchingDetailResponse;

  factory MatchingDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$MatchingDetailResponseFromJson(json);
}

@freezed
class Matching with _$Matching {
  const factory Matching({
    required int id,
    required String status,
    @JsonKey(name: 'is_participated') required bool? isParticipated,
    @JsonKey(name: 'target_dt') required DateTime targetDt,
    required Restaurant? restaurant,
    @JsonKey(name: 'chat_room') required ChatRoom? chatRoom,
    required Review? review,
    List<dynamic>? participants,
  }) = _Matching;

  factory Matching.fromJson(Map<String, dynamic> json) =>
      _$MatchingFromJson(json);
}

@freezed
class Review with _$Review {
  const factory Review({
    required int id,
    @JsonKey(name: 'prefer_id') required int preferId,
    required String feedback,
    @JsonKey(name: 'created_at') required DateTime? createdAt,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}

@freezed
class ChatRoom with _$ChatRoom {
  const factory ChatRoom({
    required int id,
    @JsonKey(name: 'created_at') required DateTime? createdAt,
  }) = _ChatRoom;

  factory ChatRoom.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomFromJson(json);
}

@freezed
class Restaurant with _$Restaurant {
  const factory Restaurant({
    required int id,
    required String name,
    @JsonKey(name: 'map_key') required String mapKey,
    @JsonKey(name: 'image_key') required String imageKey,
    required String city,
    required String region,
  }) = _Restaurant;

  factory Restaurant.fromJson(Map<String, dynamic> json) =>
      _$RestaurantFromJson(json);
}
