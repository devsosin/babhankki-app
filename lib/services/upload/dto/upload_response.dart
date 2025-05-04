import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_response.freezed.dart';
part 'upload_response.g.dart';

@freezed
class UploadResponse with _$UploadResponse {
  const factory UploadResponse({
    required PresignedImage data,
  }) = _UploadResponse;

  factory UploadResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadResponseFromJson(json);
}

@freezed
class PresignedImage with _$PresignedImage {
  const factory PresignedImage({
    required List<PresignedUrl> presignedUrls,
  }) = _PresignedImage;

  factory PresignedImage.fromJson(Map<String, dynamic> json) =>
      _$PresignedImageFromJson(json);
}

@freezed
class PresignedUrl with _$PresignedUrl {
  const factory PresignedUrl({
    required int id,
    required String url,
  }) = _PresignedUrl;

  factory PresignedUrl.fromJson(Map<String, dynamic> json) =>
      _$PresignedUrlFromJson(json);
}
