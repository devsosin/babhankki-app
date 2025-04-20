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
class Matching with _$Matching {
  const factory Matching({
    required int id,
    required String status,
    required bool isParticipated,
    required DateTime targetDt,
    required Restaurant? restaurant,
  }) = _Matching;

  factory Matching.fromJson(Map<String, dynamic> json) =>
      _$MatchingFromJson(json);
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
