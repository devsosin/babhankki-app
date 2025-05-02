// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UploadResponseImpl _$$UploadResponseImplFromJson(Map<String, dynamic> json) =>
    _$UploadResponseImpl(
      data: PresignedImage.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UploadResponseImplToJson(
        _$UploadResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$PresignedImageImpl _$$PresignedImageImplFromJson(Map<String, dynamic> json) =>
    _$PresignedImageImpl(
      presignedUrls: (json['presigned_urls'] as List<dynamic>)
          .map((e) => PresignedUrl.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PresignedImageImplToJson(
        _$PresignedImageImpl instance) =>
    <String, dynamic>{
      'presigned_urls': instance.presignedUrls.map((e) => e.toJson()).toList(),
    };

_$PresignedUrlImpl _$$PresignedUrlImplFromJson(Map<String, dynamic> json) =>
    _$PresignedUrlImpl(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
    );

Map<String, dynamic> _$$PresignedUrlImplToJson(_$PresignedUrlImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
    };
