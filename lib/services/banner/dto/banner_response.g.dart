// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BannerResponseImpl _$$BannerResponseImplFromJson(Map<String, dynamic> json) =>
    _$BannerResponseImpl(
      data: BannerData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$BannerResponseImplToJson(
        _$BannerResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$BannerDataImpl _$$BannerDataImplFromJson(Map<String, dynamic> json) =>
    _$BannerDataImpl(
      banners: (json['banners'] as List<dynamic>)
          .map((e) => Banner.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BannerDataImplToJson(_$BannerDataImpl instance) =>
    <String, dynamic>{
      'banners': instance.banners.map((e) => e.toJson()).toList(),
    };

_$BannerImpl _$$BannerImplFromJson(Map<String, dynamic> json) => _$BannerImpl(
      imageKey: json['image_key'] as String,
    );

Map<String, dynamic> _$$BannerImplToJson(_$BannerImpl instance) =>
    <String, dynamic>{
      'image_key': instance.imageKey,
    };
