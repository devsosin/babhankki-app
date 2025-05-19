// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'secret_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SecretResponse _$SecretResponseFromJson(Map<String, dynamic> json) {
  return _SecretResponse.fromJson(json);
}

/// @nodoc
mixin _$SecretResponse {
  SecretData get data => throw _privateConstructorUsedError;

  /// Serializes this SecretResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SecretResponseCopyWith<SecretResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SecretResponseCopyWith<$Res> {
  factory $SecretResponseCopyWith(
          SecretResponse value, $Res Function(SecretResponse) then) =
      _$SecretResponseCopyWithImpl<$Res, SecretResponse>;
  @useResult
  $Res call({SecretData data});

  $SecretDataCopyWith<$Res> get data;
}

/// @nodoc
class _$SecretResponseCopyWithImpl<$Res, $Val extends SecretResponse>
    implements $SecretResponseCopyWith<$Res> {
  _$SecretResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SecretData,
    ) as $Val);
  }

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SecretDataCopyWith<$Res> get data {
    return $SecretDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SecretResponseImplCopyWith<$Res>
    implements $SecretResponseCopyWith<$Res> {
  factory _$$SecretResponseImplCopyWith(_$SecretResponseImpl value,
          $Res Function(_$SecretResponseImpl) then) =
      __$$SecretResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SecretData data});

  @override
  $SecretDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$SecretResponseImplCopyWithImpl<$Res>
    extends _$SecretResponseCopyWithImpl<$Res, _$SecretResponseImpl>
    implements _$$SecretResponseImplCopyWith<$Res> {
  __$$SecretResponseImplCopyWithImpl(
      _$SecretResponseImpl _value, $Res Function(_$SecretResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$SecretResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SecretData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SecretResponseImpl implements _SecretResponse {
  const _$SecretResponseImpl({required this.data});

  factory _$SecretResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SecretResponseImplFromJson(json);

  @override
  final SecretData data;

  @override
  String toString() {
    return 'SecretResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SecretResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SecretResponseImplCopyWith<_$SecretResponseImpl> get copyWith =>
      __$$SecretResponseImplCopyWithImpl<_$SecretResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SecretResponseImplToJson(
      this,
    );
  }
}

abstract class _SecretResponse implements SecretResponse {
  const factory _SecretResponse({required final SecretData data}) =
      _$SecretResponseImpl;

  factory _SecretResponse.fromJson(Map<String, dynamic> json) =
      _$SecretResponseImpl.fromJson;

  @override
  SecretData get data;

  /// Create a copy of SecretResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SecretResponseImplCopyWith<_$SecretResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SecretData _$SecretDataFromJson(Map<String, dynamic> json) {
  return _SecretData.fromJson(json);
}

/// @nodoc
mixin _$SecretData {
  int get secretId => throw _privateConstructorUsedError;
  int get contentId => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;

  /// Serializes this SecretData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SecretData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SecretDataCopyWith<SecretData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SecretDataCopyWith<$Res> {
  factory $SecretDataCopyWith(
          SecretData value, $Res Function(SecretData) then) =
      _$SecretDataCopyWithImpl<$Res, SecretData>;
  @useResult
  $Res call({int secretId, int contentId, String question});
}

/// @nodoc
class _$SecretDataCopyWithImpl<$Res, $Val extends SecretData>
    implements $SecretDataCopyWith<$Res> {
  _$SecretDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SecretData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? secretId = null,
    Object? contentId = null,
    Object? question = null,
  }) {
    return _then(_value.copyWith(
      secretId: null == secretId
          ? _value.secretId
          : secretId // ignore: cast_nullable_to_non_nullable
              as int,
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SecretDataImplCopyWith<$Res>
    implements $SecretDataCopyWith<$Res> {
  factory _$$SecretDataImplCopyWith(
          _$SecretDataImpl value, $Res Function(_$SecretDataImpl) then) =
      __$$SecretDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int secretId, int contentId, String question});
}

/// @nodoc
class __$$SecretDataImplCopyWithImpl<$Res>
    extends _$SecretDataCopyWithImpl<$Res, _$SecretDataImpl>
    implements _$$SecretDataImplCopyWith<$Res> {
  __$$SecretDataImplCopyWithImpl(
      _$SecretDataImpl _value, $Res Function(_$SecretDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SecretData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? secretId = null,
    Object? contentId = null,
    Object? question = null,
  }) {
    return _then(_$SecretDataImpl(
      secretId: null == secretId
          ? _value.secretId
          : secretId // ignore: cast_nullable_to_non_nullable
              as int,
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SecretDataImpl implements _SecretData {
  const _$SecretDataImpl(
      {required this.secretId,
      required this.contentId,
      required this.question});

  factory _$SecretDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SecretDataImplFromJson(json);

  @override
  final int secretId;
  @override
  final int contentId;
  @override
  final String question;

  @override
  String toString() {
    return 'SecretData(secretId: $secretId, contentId: $contentId, question: $question)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SecretDataImpl &&
            (identical(other.secretId, secretId) ||
                other.secretId == secretId) &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.question, question) ||
                other.question == question));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, secretId, contentId, question);

  /// Create a copy of SecretData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SecretDataImplCopyWith<_$SecretDataImpl> get copyWith =>
      __$$SecretDataImplCopyWithImpl<_$SecretDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SecretDataImplToJson(
      this,
    );
  }
}

abstract class _SecretData implements SecretData {
  const factory _SecretData(
      {required final int secretId,
      required final int contentId,
      required final String question}) = _$SecretDataImpl;

  factory _SecretData.fromJson(Map<String, dynamic> json) =
      _$SecretDataImpl.fromJson;

  @override
  int get secretId;
  @override
  int get contentId;
  @override
  String get question;

  /// Create a copy of SecretData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SecretDataImplCopyWith<_$SecretDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
