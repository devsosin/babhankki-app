import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_response.freezed.dart';
part 'upload_response.g.dart';

@freezed
class UploadResponse with _$UploadResponse {
  const factory UploadResponse({
    @JsonKey(name: 'data') required List<PresignedUrl> presignedUrls,
  }) = _UploadResponse;

  factory UploadResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadResponseFromJson(json);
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
