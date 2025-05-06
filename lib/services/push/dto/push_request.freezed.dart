// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PushTokenRequest _$PushTokenRequestFromJson(Map<String, dynamic> json) {
  return _PushTokenRequest.fromJson(json);
}

/// @nodoc
mixin _$PushTokenRequest {
  String get token => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;

  /// Serializes this PushTokenRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PushTokenRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PushTokenRequestCopyWith<PushTokenRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PushTokenRequestCopyWith<$Res> {
  factory $PushTokenRequestCopyWith(
          PushTokenRequest value, $Res Function(PushTokenRequest) then) =
      _$PushTokenRequestCopyWithImpl<$Res, PushTokenRequest>;
  @useResult
  $Res call({String token, String deviceId});
}

/// @nodoc
class _$PushTokenRequestCopyWithImpl<$Res, $Val extends PushTokenRequest>
    implements $PushTokenRequestCopyWith<$Res> {
  _$PushTokenRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PushTokenRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? deviceId = null,
  }) {
    return _then(_value.copyWith(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PushTokenRequestImplCopyWith<$Res>
    implements $PushTokenRequestCopyWith<$Res> {
  factory _$$PushTokenRequestImplCopyWith(_$PushTokenRequestImpl value,
          $Res Function(_$PushTokenRequestImpl) then) =
      __$$PushTokenRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String token, String deviceId});
}

/// @nodoc
class __$$PushTokenRequestImplCopyWithImpl<$Res>
    extends _$PushTokenRequestCopyWithImpl<$Res, _$PushTokenRequestImpl>
    implements _$$PushTokenRequestImplCopyWith<$Res> {
  __$$PushTokenRequestImplCopyWithImpl(_$PushTokenRequestImpl _value,
      $Res Function(_$PushTokenRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of PushTokenRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? deviceId = null,
  }) {
    return _then(_$PushTokenRequestImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PushTokenRequestImpl implements _PushTokenRequest {
  const _$PushTokenRequestImpl({required this.token, required this.deviceId});

  factory _$PushTokenRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PushTokenRequestImplFromJson(json);

  @override
  final String token;
  @override
  final String deviceId;

  @override
  String toString() {
    return 'PushTokenRequest(token: $token, deviceId: $deviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PushTokenRequestImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, deviceId);

  /// Create a copy of PushTokenRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PushTokenRequestImplCopyWith<_$PushTokenRequestImpl> get copyWith =>
      __$$PushTokenRequestImplCopyWithImpl<_$PushTokenRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PushTokenRequestImplToJson(
      this,
    );
  }
}

abstract class _PushTokenRequest implements PushTokenRequest {
  const factory _PushTokenRequest(
      {required final String token,
      required final String deviceId}) = _$PushTokenRequestImpl;

  factory _PushTokenRequest.fromJson(Map<String, dynamic> json) =
      _$PushTokenRequestImpl.fromJson;

  @override
  String get token;
  @override
  String get deviceId;

  /// Create a copy of PushTokenRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PushTokenRequestImplCopyWith<_$PushTokenRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
