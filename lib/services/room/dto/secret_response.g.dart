// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secret_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SecretResponseImpl _$$SecretResponseImplFromJson(Map<String, dynamic> json) =>
    _$SecretResponseImpl(
      data: SecretData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SecretResponseImplToJson(
        _$SecretResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$SecretDataImpl _$$SecretDataImplFromJson(Map<String, dynamic> json) =>
    _$SecretDataImpl(
      secretId: (json['secret_id'] as num).toInt(),
      contentId: (json['content_id'] as num).toInt(),
      question: json['question'] as String,
    );

Map<String, dynamic> _$$SecretDataImplToJson(_$SecretDataImpl instance) =>
    <String, dynamic>{
      'secret_id': instance.secretId,
      'content_id': instance.contentId,
      'question': instance.question,
    };
