// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'secret_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SecretHeartRequest _$SecretHeartRequestFromJson(Map<String, dynamic> json) {
  return _SecretHeartRequest.fromJson(json);
}

/// @nodoc
mixin _$SecretHeartRequest {
  int get targetId => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get appeal => throw _privateConstructorUsedError;

  /// Serializes this SecretHeartRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SecretHeartRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SecretHeartRequestCopyWith<SecretHeartRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SecretHeartRequestCopyWith<$Res> {
  factory $SecretHeartRequestCopyWith(
          SecretHeartRequest value, $Res Function(SecretHeartRequest) then) =
      _$SecretHeartRequestCopyWithImpl<$Res, SecretHeartRequest>;
  @useResult
  $Res call({int targetId, String reason, String appeal});
}

/// @nodoc
class _$SecretHeartRequestCopyWithImpl<$Res, $Val extends SecretHeartRequest>
    implements $SecretHeartRequestCopyWith<$Res> {
  _$SecretHeartRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SecretHeartRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetId = null,
    Object? reason = null,
    Object? appeal = null,
  }) {
    return _then(_value.copyWith(
      targetId: null == targetId
          ? _value.targetId
          : targetId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      appeal: null == appeal
          ? _value.appeal
          : appeal // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SecretHeartRequestImplCopyWith<$Res>
    implements $SecretHeartRequestCopyWith<$Res> {
  factory _$$SecretHeartRequestImplCopyWith(_$SecretHeartRequestImpl value,
          $Res Function(_$SecretHeartRequestImpl) then) =
      __$$SecretHeartRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int targetId, String reason, String appeal});
}

/// @nodoc
class __$$SecretHeartRequestImplCopyWithImpl<$Res>
    extends _$SecretHeartRequestCopyWithImpl<$Res, _$SecretHeartRequestImpl>
    implements _$$SecretHeartRequestImplCopyWith<$Res> {
  __$$SecretHeartRequestImplCopyWithImpl(_$SecretHeartRequestImpl _value,
      $Res Function(_$SecretHeartRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of SecretHeartRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetId = null,
    Object? reason = null,
    Object? appeal = null,
  }) {
    return _then(_$SecretHeartRequestImpl(
      targetId: null == targetId
          ? _value.targetId
          : targetId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      appeal: null == appeal
          ? _value.appeal
          : appeal // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SecretHeartRequestImpl implements _SecretHeartRequest {
  const _$SecretHeartRequestImpl(
      {required this.targetId, required this.reason, required this.appeal});

  factory _$SecretHeartRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SecretHeartRequestImplFromJson(json);

  @override
  final int targetId;
  @override
  final String reason;
  @override
  final String appeal;

  @override
  String toString() {
    return 'SecretHeartRequest(targetId: $targetId, reason: $reason, appeal: $appeal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SecretHeartRequestImpl &&
            (identical(other.targetId, targetId) ||
                other.targetId == targetId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.appeal, appeal) || other.appeal == appeal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, targetId, reason, appeal);

  /// Create a copy of SecretHeartRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SecretHeartRequestImplCopyWith<_$SecretHeartRequestImpl> get copyWith =>
      __$$SecretHeartRequestImplCopyWithImpl<_$SecretHeartRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SecretHeartRequestImplToJson(
      this,
    );
  }
}

abstract class _SecretHeartRequest implements SecretHeartRequest {
  const factory _SecretHeartRequest(
      {required final int targetId,
      required final String reason,
      required final String appeal}) = _$SecretHeartRequestImpl;

  factory _SecretHeartRequest.fromJson(Map<String, dynamic> json) =
      _$SecretHeartRequestImpl.fromJson;

  @override
  int get targetId;
  @override
  String get reason;
  @override
  String get appeal;

  /// Create a copy of SecretHeartRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SecretHeartRequestImplCopyWith<_$SecretHeartRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
