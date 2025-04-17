import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner_response.freezed.dart';
part 'banner_response.g.dart';

@freezed
class BannerResponse with _$BannerResponse {
  factory BannerResponse({
    @JsonKey(name: 'data') required List<Banner> banners,
  }) = _BannerResponse;

  factory BannerResponse.fromJson(Map<String, dynamic> json) =>
      _$BannerResponseFromJson(json);
}

@freezed
class Banner with _$Banner {
  factory Banner({
    required String imageKey,
  }) = _Banner;

  factory Banner.fromJson(Map<String, dynamic> json) => _$BannerFromJson(json);
}
