// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'selso_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SelsoResponse _$SelsoResponseFromJson(Map<String, dynamic> json) {
  return _SelsoResponse.fromJson(json);
}

/// @nodoc
mixin _$SelsoResponse {
  Selso get data => throw _privateConstructorUsedError;

  /// Serializes this SelsoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SelsoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelsoResponseCopyWith<SelsoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelsoResponseCopyWith<$Res> {
  factory $SelsoResponseCopyWith(
          SelsoResponse value, $Res Function(SelsoResponse) then) =
      _$SelsoResponseCopyWithImpl<$Res, SelsoResponse>;
  @useResult
  $Res call({Selso data});

  $SelsoCopyWith<$Res> get data;
}

/// @nodoc
class _$SelsoResponseCopyWithImpl<$Res, $Val extends SelsoResponse>
    implements $SelsoResponseCopyWith<$Res> {
  _$SelsoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelsoResponse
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
              as Selso,
    ) as $Val);
  }

  /// Create a copy of SelsoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SelsoCopyWith<$Res> get data {
    return $SelsoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SelsoResponseImplCopyWith<$Res>
    implements $SelsoResponseCopyWith<$Res> {
  factory _$$SelsoResponseImplCopyWith(
          _$SelsoResponseImpl value, $Res Function(_$SelsoResponseImpl) then) =
      __$$SelsoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Selso data});

  @override
  $SelsoCopyWith<$Res> get data;
}

/// @nodoc
class __$$SelsoResponseImplCopyWithImpl<$Res>
    extends _$SelsoResponseCopyWithImpl<$Res, _$SelsoResponseImpl>
    implements _$$SelsoResponseImplCopyWith<$Res> {
  __$$SelsoResponseImplCopyWithImpl(
      _$SelsoResponseImpl _value, $Res Function(_$SelsoResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelsoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$SelsoResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Selso,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SelsoResponseImpl implements _SelsoResponse {
  const _$SelsoResponseImpl({required this.data});

  factory _$SelsoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelsoResponseImplFromJson(json);

  @override
  final Selso data;

  @override
  String toString() {
    return 'SelsoResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelsoResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of SelsoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelsoResponseImplCopyWith<_$SelsoResponseImpl> get copyWith =>
      __$$SelsoResponseImplCopyWithImpl<_$SelsoResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SelsoResponseImplToJson(
      this,
    );
  }
}

abstract class _SelsoResponse implements SelsoResponse {
  const factory _SelsoResponse({required final Selso data}) =
      _$SelsoResponseImpl;

  factory _SelsoResponse.fromJson(Map<String, dynamic> json) =
      _$SelsoResponseImpl.fromJson;

  @override
  Selso get data;

  /// Create a copy of SelsoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelsoResponseImplCopyWith<_$SelsoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Selso _$SelsoFromJson(Map<String, dynamic> json) {
  return _Selso.fromJson(json);
}

/// @nodoc
mixin _$Selso {
  Map<String, bool> get answer => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  bool get isOpen => throw _privateConstructorUsedError;

  /// Serializes this Selso to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Selso
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelsoCopyWith<Selso> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelsoCopyWith<$Res> {
  factory $SelsoCopyWith(Selso value, $Res Function(Selso) then) =
      _$SelsoCopyWithImpl<$Res, Selso>;
  @useResult
  $Res call({Map<String, bool> answer, int id, bool isOpen});
}

/// @nodoc
class _$SelsoCopyWithImpl<$Res, $Val extends Selso>
    implements $SelsoCopyWith<$Res> {
  _$SelsoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Selso
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? answer = null,
    Object? id = null,
    Object? isOpen = null,
  }) {
    return _then(_value.copyWith(
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SelsoImplCopyWith<$Res> implements $SelsoCopyWith<$Res> {
  factory _$$SelsoImplCopyWith(
          _$SelsoImpl value, $Res Function(_$SelsoImpl) then) =
      __$$SelsoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, bool> answer, int id, bool isOpen});
}

/// @nodoc
class __$$SelsoImplCopyWithImpl<$Res>
    extends _$SelsoCopyWithImpl<$Res, _$SelsoImpl>
    implements _$$SelsoImplCopyWith<$Res> {
  __$$SelsoImplCopyWithImpl(
      _$SelsoImpl _value, $Res Function(_$SelsoImpl) _then)
      : super(_value, _then);

  /// Create a copy of Selso
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? answer = null,
    Object? id = null,
    Object? isOpen = null,
  }) {
    return _then(_$SelsoImpl(
      answer: null == answer
          ? _value._answer
          : answer // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SelsoImpl implements _Selso {
  const _$SelsoImpl(
      {required final Map<String, bool> answer,
      required this.id,
      required this.isOpen})
      : _answer = answer;

  factory _$SelsoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelsoImplFromJson(json);

  final Map<String, bool> _answer;
  @override
  Map<String, bool> get answer {
    if (_answer is EqualUnmodifiableMapView) return _answer;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_answer);
  }

  @override
  final int id;
  @override
  final bool isOpen;

  @override
  String toString() {
    return 'Selso(answer: $answer, id: $id, isOpen: $isOpen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelsoImpl &&
            const DeepCollectionEquality().equals(other._answer, _answer) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_answer), id, isOpen);

  /// Create a copy of Selso
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelsoImplCopyWith<_$SelsoImpl> get copyWith =>
      __$$SelsoImplCopyWithImpl<_$SelsoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SelsoImplToJson(
      this,
    );
  }
}

abstract class _Selso implements Selso {
  const factory _Selso(
      {required final Map<String, bool> answer,
      required final int id,
      required final bool isOpen}) = _$SelsoImpl;

  factory _Selso.fromJson(Map<String, dynamic> json) = _$SelsoImpl.fromJson;

  @override
  Map<String, bool> get answer;
  @override
  int get id;
  @override
  bool get isOpen;

  /// Create a copy of Selso
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelsoImplCopyWith<_$SelsoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SelsoAnswerResponse _$SelsoAnswerResponseFromJson(Map<String, dynamic> json) {
  return _SelsoAnswerResponse.fromJson(json);
}

/// @nodoc
mixin _$SelsoAnswerResponse {
  SelsoAnswer get data => throw _privateConstructorUsedError;

  /// Serializes this SelsoAnswerResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SelsoAnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelsoAnswerResponseCopyWith<SelsoAnswerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelsoAnswerResponseCopyWith<$Res> {
  factory $SelsoAnswerResponseCopyWith(
          SelsoAnswerResponse value, $Res Function(SelsoAnswerResponse) then) =
      _$SelsoAnswerResponseCopyWithImpl<$Res, SelsoAnswerResponse>;
  @useResult
  $Res call({SelsoAnswer data});

  $SelsoAnswerCopyWith<$Res> get data;
}

/// @nodoc
class _$SelsoAnswerResponseCopyWithImpl<$Res, $Val extends SelsoAnswerResponse>
    implements $SelsoAnswerResponseCopyWith<$Res> {
  _$SelsoAnswerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelsoAnswerResponse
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
              as SelsoAnswer,
    ) as $Val);
  }

  /// Create a copy of SelsoAnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SelsoAnswerCopyWith<$Res> get data {
    return $SelsoAnswerCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SelsoAnswerResponseImplCopyWith<$Res>
    implements $SelsoAnswerResponseCopyWith<$Res> {
  factory _$$SelsoAnswerResponseImplCopyWith(_$SelsoAnswerResponseImpl value,
          $Res Function(_$SelsoAnswerResponseImpl) then) =
      __$$SelsoAnswerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SelsoAnswer data});

  @override
  $SelsoAnswerCopyWith<$Res> get data;
}

/// @nodoc
class __$$SelsoAnswerResponseImplCopyWithImpl<$Res>
    extends _$SelsoAnswerResponseCopyWithImpl<$Res, _$SelsoAnswerResponseImpl>
    implements _$$SelsoAnswerResponseImplCopyWith<$Res> {
  __$$SelsoAnswerResponseImplCopyWithImpl(_$SelsoAnswerResponseImpl _value,
      $Res Function(_$SelsoAnswerResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelsoAnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$SelsoAnswerResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SelsoAnswer,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SelsoAnswerResponseImpl implements _SelsoAnswerResponse {
  const _$SelsoAnswerResponseImpl({required this.data});

  factory _$SelsoAnswerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelsoAnswerResponseImplFromJson(json);

  @override
  final SelsoAnswer data;

  @override
  String toString() {
    return 'SelsoAnswerResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelsoAnswerResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of SelsoAnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelsoAnswerResponseImplCopyWith<_$SelsoAnswerResponseImpl> get copyWith =>
      __$$SelsoAnswerResponseImplCopyWithImpl<_$SelsoAnswerResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SelsoAnswerResponseImplToJson(
      this,
    );
  }
}

abstract class _SelsoAnswerResponse implements SelsoAnswerResponse {
  const factory _SelsoAnswerResponse({required final SelsoAnswer data}) =
      _$SelsoAnswerResponseImpl;

  factory _SelsoAnswerResponse.fromJson(Map<String, dynamic> json) =
      _$SelsoAnswerResponseImpl.fromJson;

  @override
  SelsoAnswer get data;

  /// Create a copy of SelsoAnswerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelsoAnswerResponseImplCopyWith<_$SelsoAnswerResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SelsoAnswer _$SelsoAnswerFromJson(Map<String, dynamic> json) {
  return _SelsoAnswer.fromJson(json);
}

/// @nodoc
mixin _$SelsoAnswer {
  String get answer => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;

  /// Serializes this SelsoAnswer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SelsoAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelsoAnswerCopyWith<SelsoAnswer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelsoAnswerCopyWith<$Res> {
  factory $SelsoAnswerCopyWith(
          SelsoAnswer value, $Res Function(SelsoAnswer) then) =
      _$SelsoAnswerCopyWithImpl<$Res, SelsoAnswer>;
  @useResult
  $Res call({String answer, int id});
}

/// @nodoc
class _$SelsoAnswerCopyWithImpl<$Res, $Val extends SelsoAnswer>
    implements $SelsoAnswerCopyWith<$Res> {
  _$SelsoAnswerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelsoAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? answer = null,
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SelsoAnswerImplCopyWith<$Res>
    implements $SelsoAnswerCopyWith<$Res> {
  factory _$$SelsoAnswerImplCopyWith(
          _$SelsoAnswerImpl value, $Res Function(_$SelsoAnswerImpl) then) =
      __$$SelsoAnswerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String answer, int id});
}

/// @nodoc
class __$$SelsoAnswerImplCopyWithImpl<$Res>
    extends _$SelsoAnswerCopyWithImpl<$Res, _$SelsoAnswerImpl>
    implements _$$SelsoAnswerImplCopyWith<$Res> {
  __$$SelsoAnswerImplCopyWithImpl(
      _$SelsoAnswerImpl _value, $Res Function(_$SelsoAnswerImpl) _then)
      : super(_value, _then);

  /// Create a copy of SelsoAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? answer = null,
    Object? id = null,
  }) {
    return _then(_$SelsoAnswerImpl(
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SelsoAnswerImpl implements _SelsoAnswer {
  const _$SelsoAnswerImpl({required this.answer, required this.id});

  factory _$SelsoAnswerImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelsoAnswerImplFromJson(json);

  @override
  final String answer;
  @override
  final int id;

  @override
  String toString() {
    return 'SelsoAnswer(answer: $answer, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelsoAnswerImpl &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, answer, id);

  /// Create a copy of SelsoAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelsoAnswerImplCopyWith<_$SelsoAnswerImpl> get copyWith =>
      __$$SelsoAnswerImplCopyWithImpl<_$SelsoAnswerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SelsoAnswerImplToJson(
      this,
    );
  }
}

abstract class _SelsoAnswer implements SelsoAnswer {
  const factory _SelsoAnswer(
      {required final String answer,
      required final int id}) = _$SelsoAnswerImpl;

  factory _SelsoAnswer.fromJson(Map<String, dynamic> json) =
      _$SelsoAnswerImpl.fromJson;

  @override
  String get answer;
  @override
  int get id;

  /// Create a copy of SelsoAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelsoAnswerImplCopyWith<_$SelsoAnswerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
