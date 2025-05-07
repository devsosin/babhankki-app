// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PushTokenRequestImpl _$$PushTokenRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PushTokenRequestImpl(
      token: json['token'] as String,
      deviceId: json['device_id'] as String,
    );

Map<String, dynamic> _$$PushTokenRequestImplToJson(
        _$PushTokenRequestImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'device_id': instance.deviceId,
    };
