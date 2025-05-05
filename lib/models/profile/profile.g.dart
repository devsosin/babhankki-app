// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileImpl _$$ProfileImplFromJson(Map<String, dynamic> json) =>
    _$ProfileImpl(
      userId: (json['user_id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      regions: json['regions'] as String?,
      imageKey: json['image_key'] as String?,
      proofKey: json['proof_key'] as String?,
      mbti: json['mbti'] as String?,
      score: (json['score'] as num).toInt(),
    );

Map<String, dynamic> _$$ProfileImplToJson(_$ProfileImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'nickname': instance.nickname,
      'regions': instance.regions,
      'image_key': instance.imageKey,
      'proof_key': instance.proofKey,
      'mbti': instance.mbti,
      'score': instance.score,
    };
