// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    _$LoginRequestImpl(
      username: json['username'] as String,
      password: json['password'] as String,
      loginType: json['login_type'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      accessToken: json['access_token'] as String?,
      name: json['name'] as String?,
      birth: json['birth'] as String?,
      gender: json['gender'] as bool?,
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'login_type': instance.loginType,
      'email': instance.email,
      'phone': instance.phone,
      'access_token': instance.accessToken,
      'name': instance.name,
      'birth': instance.birth,
      'gender': instance.gender,
    };
