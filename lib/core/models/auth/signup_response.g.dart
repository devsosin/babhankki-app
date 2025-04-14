// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignupResponseImpl _$$SignupResponseImplFromJson(Map<String, dynamic> json) =>
    _$SignupResponseImpl(
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SignupResponseImplToJson(
        _$SignupResponseImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
    };

_$CookieImpl _$$CookieImplFromJson(Map<String, dynamic> json) => _$CookieImpl(
      authorization: json['authorization'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$$CookieImplToJson(_$CookieImpl instance) =>
    <String, dynamic>{
      'authorization': instance.authorization,
      'refresh': instance.refresh,
    };

_$SignupDataImpl _$$SignupDataImplFromJson(Map<String, dynamic> json) =>
    _$SignupDataImpl(
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SignupDataImplToJson(_$SignupDataImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
