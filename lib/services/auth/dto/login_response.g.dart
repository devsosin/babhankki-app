// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CookieImpl _$$CookieImplFromJson(Map<String, dynamic> json) => _$CookieImpl(
      authorization: json['authorization'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$$CookieImplToJson(_$CookieImpl instance) =>
    <String, dynamic>{
      'authorization': instance.authorization,
      'refresh': instance.refresh,
    };

_$LoginDataImpl _$$LoginDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginDataImpl(
      message: json['message'] as String,
      hasProfile: json['has_profile'] as bool,
    );

Map<String, dynamic> _$$LoginDataImplToJson(_$LoginDataImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'has_profile': instance.hasProfile,
    };
