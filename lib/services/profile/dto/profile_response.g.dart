// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileResponseImpl _$$ProfileResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfileResponseImpl(
      data: ProfileData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProfileResponseImplToJson(
        _$ProfileResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$ProfileDataImpl _$$ProfileDataImplFromJson(Map<String, dynamic> json) =>
    _$ProfileDataImpl(
      userId: (json['user_id'] as num).toInt(),
      nickname: json['nickname'] as String,
      regions: json['regions'] as String,
      imageKey: json['image_key'] as String?,
      proofKey: json['proof_key'] as String,
      mbti: json['mbti'] as String,
      score: (json['score'] as num).toInt(),
    );

Map<String, dynamic> _$$ProfileDataImplToJson(_$ProfileDataImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'nickname': instance.nickname,
      'regions': instance.regions,
      'image_key': instance.imageKey,
      'proof_key': instance.proofKey,
      'mbti': instance.mbti,
      'score': instance.score,
    };
