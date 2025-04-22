// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileRequestImpl _$$ProfileRequestImplFromJson(Map<String, dynamic> json) =>
    _$ProfileRequestImpl(
      nickname: json['nickname'] as String,
      regions: json['regions'] as String,
      mbti: json['mbti'] as String,
      proofKey: json['proof_key'] as String,
    );

Map<String, dynamic> _$$ProfileRequestImplToJson(
        _$ProfileRequestImpl instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'regions': instance.regions,
      'mbti': instance.mbti,
      'proof_key': instance.proofKey,
    };
