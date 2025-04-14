// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignupRequestImpl _$$SignupRequestImplFromJson(Map<String, dynamic> json) =>
    _$SignupRequestImpl(
      username: json['username'] as String,
      password: json['password'] as String,
      loginType: json['login_type'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      accessToken: json['access_token'] as String?,
    );

Map<String, dynamic> _$$SignupRequestImplToJson(_$SignupRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'login_type': instance.loginType,
      'email': instance.email,
      'phone': instance.phone,
      'access_token': instance.accessToken,
    };
