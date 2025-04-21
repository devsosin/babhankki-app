import 'package:freezed_annotation/freezed_annotation.dart';

part 'interest_response.freezed.dart';
part 'interest_response.g.dart';

@freezed
class InterestResponse with _$InterestResponse {
  factory InterestResponse({
    @JsonKey(name: 'data') required List<InterestCategory> categories,
  }) = _InterestResponse;

  factory InterestResponse.fromJson(Map<String, dynamic> json) =>
      _$InterestResponseFromJson(json);
}

@freezed
class InterestCategory with _$InterestCategory {
  factory InterestCategory({
    required int categoryId,
    required String categoryName,
    required List<Interest> interests,
  }) = _InterestCategory;

  factory InterestCategory.fromJson(Map<String, dynamic> json) =>
      _$InterestCategoryFromJson(json);
}

@freezed
class Interest with _$Interest {
  factory Interest({
    required int id,
    required String name,
  }) = _Interest;

  factory Interest.fromJson(Map<String, dynamic> json) =>
      _$InterestFromJson(json);
}
