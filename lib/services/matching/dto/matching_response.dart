import 'package:freezed_annotation/freezed_annotation.dart';

part 'matching_response.freezed.dart';
part 'matching_response.g.dart';

@freezed
class MatchingResponse with _$MatchingResponse {
  const factory MatchingResponse({
    @JsonKey(name: 'data') required List<Matching> matchings,
  }) = _MatchingResponse;

  factory MatchingResponse.fromJson(Map<String, dynamic> json) =>
      _$MatchingResponseFromJson(json);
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
    required bool? isParticipated,
    required DateTime targetDt,
    required Restaurant? restaurant,
    required ChatRoom? chatRoom,
    required Review? review,
  }) = _Matching;

  factory Matching.fromJson(Map<String, dynamic> json) =>
      _$MatchingFromJson(json);
}

@freezed
class Review with _$Review {
  const factory Review({
    required int id,
    required int preferId,
    required String feedback,
    required DateTime? createdAt,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}

@freezed
class ChatRoom with _$ChatRoom {
  const factory ChatRoom({
    required int id,
    required DateTime? createdAt,
  }) = _ChatRoom;

  factory ChatRoom.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomFromJson(json);
}

@freezed
class Restaurant with _$Restaurant {
  const factory Restaurant({
    required int id,
    required String name,
    required String mapKey,
    required String imageKey,
    required String city,
    required String region,
  }) = _Restaurant;

  factory Restaurant.fromJson(Map<String, dynamic> json) =>
      _$RestaurantFromJson(json);
}
