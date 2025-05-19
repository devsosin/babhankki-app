// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secret_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SecretHeartRequestImpl _$$SecretHeartRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$SecretHeartRequestImpl(
      targetId: (json['target_id'] as num).toInt(),
      reason: json['reason'] as String,
      appeal: json['appeal'] as String,
    );

Map<String, dynamic> _$$SecretHeartRequestImplToJson(
        _$SecretHeartRequestImpl instance) =>
    <String, dynamic>{
      'target_id': instance.targetId,
      'reason': instance.reason,
      'appeal': instance.appeal,
    };
