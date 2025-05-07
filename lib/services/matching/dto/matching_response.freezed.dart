// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'matching_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MatchingResponse _$MatchingResponseFromJson(Map<String, dynamic> json) {
  return _MatchingResponse.fromJson(json);
}

/// @nodoc
mixin _$MatchingResponse {
  MatchingData get data => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this MatchingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchingResponseCopyWith<MatchingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchingResponseCopyWith<$Res> {
  factory $MatchingResponseCopyWith(
          MatchingResponse value, $Res Function(MatchingResponse) then) =
      _$MatchingResponseCopyWithImpl<$Res, MatchingResponse>;
  @useResult
  $Res call({MatchingData data, String? message, String? timestamp});

  $MatchingDataCopyWith<$Res> get data;
}

/// @nodoc
class _$MatchingResponseCopyWithImpl<$Res, $Val extends MatchingResponse>
    implements $MatchingResponseCopyWith<$Res> {
  _$MatchingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as MatchingData,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MatchingDataCopyWith<$Res> get data {
    return $MatchingDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MatchingResponseImplCopyWith<$Res>
    implements $MatchingResponseCopyWith<$Res> {
  factory _$$MatchingResponseImplCopyWith(_$MatchingResponseImpl value,
          $Res Function(_$MatchingResponseImpl) then) =
      __$$MatchingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MatchingData data, String? message, String? timestamp});

  @override
  $MatchingDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$MatchingResponseImplCopyWithImpl<$Res>
    extends _$MatchingResponseCopyWithImpl<$Res, _$MatchingResponseImpl>
    implements _$$MatchingResponseImplCopyWith<$Res> {
  __$$MatchingResponseImplCopyWithImpl(_$MatchingResponseImpl _value,
      $Res Function(_$MatchingResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_$MatchingResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as MatchingData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingResponseImpl implements _MatchingResponse {
  const _$MatchingResponseImpl({required this.data});

  factory _$MatchingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingResponseImplFromJson(json);

  @override
  final MatchingData data;

  @override
  String toString() {
    return 'MatchingResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchingResponseImplCopyWith<_$MatchingResponseImpl> get copyWith =>
      __$$MatchingResponseImplCopyWithImpl<_$MatchingResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MatchingResponseImplToJson(
      this,
    );
  }
}

abstract class _MatchingResponse implements MatchingResponse {
  const factory _MatchingResponse({required final MatchingData data}) =
      _$MatchingResponseImpl;

  factory _MatchingResponse.fromJson(Map<String, dynamic> json) =
      _$MatchingResponseImpl.fromJson;

  @override
  MatchingData get data;

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingResponseImplCopyWith<_$MatchingResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MatchingData _$MatchingDataFromJson(Map<String, dynamic> json) {
  return _MatchingData.fromJson(json);
}

/// @nodoc
mixin _$MatchingData {
  List<Matching> get matchings => throw _privateConstructorUsedError;

  /// Serializes this MatchingData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchingDataCopyWith<MatchingData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchingDataCopyWith<$Res> {
  factory $MatchingDataCopyWith(
          MatchingData value, $Res Function(MatchingData) then) =
      _$MatchingDataCopyWithImpl<$Res, MatchingData>;
  @useResult
  $Res call({List<Matching> matchings});
}

/// @nodoc
class _$MatchingDataCopyWithImpl<$Res, $Val extends MatchingData>
    implements $MatchingDataCopyWith<$Res> {
  _$MatchingDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchings = null,
  }) {
    return _then(_value.copyWith(
      matchings: null == matchings
          ? _value.matchings
          : matchings // ignore: cast_nullable_to_non_nullable
              as List<Matching>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MatchingDataImplCopyWith<$Res>
    implements $MatchingDataCopyWith<$Res> {
  factory _$$MatchingDataImplCopyWith(
          _$MatchingDataImpl value, $Res Function(_$MatchingDataImpl) then) =
      __$$MatchingDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Matching> matchings});
}

/// @nodoc
class __$$MatchingDataImplCopyWithImpl<$Res>
    extends _$MatchingDataCopyWithImpl<$Res, _$MatchingDataImpl>
    implements _$$MatchingDataImplCopyWith<$Res> {
  __$$MatchingDataImplCopyWithImpl(
      _$MatchingDataImpl _value, $Res Function(_$MatchingDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchings = null,
  }) {
    return _then(_$MatchingDataImpl(
      matchings: null == matchings
          ? _value._matchings
          : matchings // ignore: cast_nullable_to_non_nullable
              as List<Matching>,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingResponseImpl implements _MatchingResponse {
  const _$MatchingResponseImpl(
      {required this.data, this.message, this.timestamp});

  factory _$MatchingDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingDataImplFromJson(json);

  @override
  List<Matching> get matchings {
    if (_matchings is EqualUnmodifiableListView) return _matchings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matchings);
  }

  @override
  String toString() {
    return 'MatchingData(matchings: $matchings)';
  final MatchingData data;
  @override
  final String? message;
  @override
  final String? timestamp;

  @override
  String toString() {
    return 'MatchingResponse(data: $data, message: $message, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data, message, timestamp);

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchingDataImplCopyWith<_$MatchingDataImpl> get copyWith =>
      __$$MatchingDataImplCopyWithImpl<_$MatchingDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MatchingDataImplToJson(
      this,
    );
  }
}

abstract class _MatchingData implements MatchingData {
  const factory _MatchingResponse(
      {required final MatchingData data,
      final String? message,
      final String? timestamp}) = _$MatchingResponseImpl;

  factory _MatchingData.fromJson(Map<String, dynamic> json) =
      _$MatchingDataImpl.fromJson;

  @override
  MatchingData get data;
  @override
  String? get message;
  @override
  String? get timestamp;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingDataImplCopyWith<_$MatchingDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MatchingData _$MatchingDataFromJson(Map<String, dynamic> json) {
  return _MatchingData.fromJson(json);
}

/// @nodoc
mixin _$MatchingData {
  List<Matching> get matchings => throw _privateConstructorUsedError;

  /// Serializes this MatchingData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchingDataCopyWith<MatchingData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchingDataCopyWith<$Res> {
  factory $MatchingDataCopyWith(
          MatchingData value, $Res Function(MatchingData) then) =
      _$MatchingDataCopyWithImpl<$Res, MatchingData>;
  @useResult
  $Res call({List<Matching> matchings});
}

/// @nodoc
class _$MatchingDataCopyWithImpl<$Res, $Val extends MatchingData>
    implements $MatchingDataCopyWith<$Res> {
  _$MatchingDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchings = null,
  }) {
    return _then(_value.copyWith(
      matchings: null == matchings
          ? _value.matchings
          : matchings // ignore: cast_nullable_to_non_nullable
              as List<Matching>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MatchingDataImplCopyWith<$Res>
    implements $MatchingDataCopyWith<$Res> {
  factory _$$MatchingDataImplCopyWith(
          _$MatchingDataImpl value, $Res Function(_$MatchingDataImpl) then) =
      __$$MatchingDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Matching> matchings});
}

/// @nodoc
class __$$MatchingDataImplCopyWithImpl<$Res>
    extends _$MatchingDataCopyWithImpl<$Res, _$MatchingDataImpl>
    implements _$$MatchingDataImplCopyWith<$Res> {
  __$$MatchingDataImplCopyWithImpl(
      _$MatchingDataImpl _value, $Res Function(_$MatchingDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchings = null,
  }) {
    return _then(_$MatchingDataImpl(
      matchings: null == matchings
          ? _value._matchings
          : matchings // ignore: cast_nullable_to_non_nullable
              as List<Matching>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingDataImpl implements _MatchingData {
  const _$MatchingDataImpl({required final List<Matching> matchings})
      : _matchings = matchings;

  factory _$MatchingDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingDataImplFromJson(json);

  final List<Matching> _matchings;
  @override
  List<Matching> get matchings {
    if (_matchings is EqualUnmodifiableListView) return _matchings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matchings);
  }

  @override
  String toString() {
    return 'MatchingData(matchings: $matchings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingDataImpl &&
            const DeepCollectionEquality()
                .equals(other._matchings, _matchings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_matchings));

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchingDataImplCopyWith<_$MatchingDataImpl> get copyWith =>
      __$$MatchingDataImplCopyWithImpl<_$MatchingDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MatchingDataImplToJson(
      this,
    );
  }
}

abstract class _MatchingData implements MatchingData {
  const factory _MatchingData({required final List<Matching> matchings}) =
      _$MatchingDataImpl;

  factory _MatchingData.fromJson(Map<String, dynamic> json) =
      _$MatchingDataImpl.fromJson;

  @override
  List<Matching> get matchings;

  /// Create a copy of MatchingData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingDataImplCopyWith<_$MatchingDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MatchingDetailResponse _$MatchingDetailResponseFromJson(
    Map<String, dynamic> json) {
  return _MatchingDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$MatchingDetailResponse {
  @JsonKey(name: 'data')
  Matching get matching => throw _privateConstructorUsedError;

  /// Serializes this MatchingDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchingDetailResponseCopyWith<MatchingDetailResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchingDetailResponseCopyWith<$Res> {
  factory $MatchingDetailResponseCopyWith(MatchingDetailResponse value,
          $Res Function(MatchingDetailResponse) then) =
      _$MatchingDetailResponseCopyWithImpl<$Res, MatchingDetailResponse>;
  @useResult
  $Res call({@JsonKey(name: 'data') Matching matching});

  $MatchingCopyWith<$Res> get matching;
}

/// @nodoc
class _$MatchingDetailResponseCopyWithImpl<$Res,
        $Val extends MatchingDetailResponse>
    implements $MatchingDetailResponseCopyWith<$Res> {
  _$MatchingDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matching = null,
  }) {
    return _then(_value.copyWith(
      matching: null == matching
          ? _value.matching
          : matching // ignore: cast_nullable_to_non_nullable
              as Matching,
    ) as $Val);
  }

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MatchingCopyWith<$Res> get matching {
    return $MatchingCopyWith<$Res>(_value.matching, (value) {
      return _then(_value.copyWith(matching: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MatchingDetailResponseImplCopyWith<$Res>
    implements $MatchingDetailResponseCopyWith<$Res> {
  factory _$$MatchingDetailResponseImplCopyWith(
          _$MatchingDetailResponseImpl value,
          $Res Function(_$MatchingDetailResponseImpl) then) =
      __$$MatchingDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'data') Matching matching});

  @override
  $MatchingCopyWith<$Res> get matching;
}

/// @nodoc
class __$$MatchingDetailResponseImplCopyWithImpl<$Res>
    extends _$MatchingDetailResponseCopyWithImpl<$Res,
        _$MatchingDetailResponseImpl>
    implements _$$MatchingDetailResponseImplCopyWith<$Res> {
  __$$MatchingDetailResponseImplCopyWithImpl(
      _$MatchingDetailResponseImpl _value,
      $Res Function(_$MatchingDetailResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matching = null,
  }) {
    return _then(_$MatchingDetailResponseImpl(
      matching: null == matching
          ? _value.matching
          : matching // ignore: cast_nullable_to_non_nullable
              as Matching,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingDetailResponseImpl implements _MatchingDetailResponse {
  const _$MatchingDetailResponseImpl(
      {@JsonKey(name: 'data') required this.matching});

  factory _$MatchingDetailResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingDetailResponseImplFromJson(json);

  @override
  @JsonKey(name: 'data')
  final Matching matching;

  @override
  String toString() {
    return 'MatchingDetailResponse(matching: $matching)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingDetailResponseImpl &&
            (identical(other.matching, matching) ||
                other.matching == matching));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, matching);

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchingDetailResponseImplCopyWith<_$MatchingDetailResponseImpl>
      get copyWith => __$$MatchingDetailResponseImplCopyWithImpl<
          _$MatchingDetailResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MatchingDetailResponseImplToJson(
      this,
    );
  }
}

abstract class _MatchingDetailResponse implements MatchingDetailResponse {
  const factory _MatchingDetailResponse(
          {@JsonKey(name: 'data') required final Matching matching}) =
      _$MatchingDetailResponseImpl;

  factory _MatchingDetailResponse.fromJson(Map<String, dynamic> json) =
      _$MatchingDetailResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  Matching get matching;

  /// Create a copy of MatchingDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingDetailResponseImplCopyWith<_$MatchingDetailResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Matching _$MatchingFromJson(Map<String, dynamic> json) {
  return _Matching.fromJson(json);
}

/// @nodoc
mixin _$Matching {
  int get id => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_participated')
  bool? get isParticipated => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_dt')
  DateTime get targetDt => throw _privateConstructorUsedError;
  Restaurant? get restaurant => throw _privateConstructorUsedError;
  ContentRoom? get room => throw _privateConstructorUsedError;
  Review? get review => throw _privateConstructorUsedError;
  List<dynamic>? get participants => throw _privateConstructorUsedError;

  /// Serializes this Matching to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchingCopyWith<Matching> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchingCopyWith<$Res> {
  factory $MatchingCopyWith(Matching value, $Res Function(Matching) then) =
      _$MatchingCopyWithImpl<$Res, Matching>;
  @useResult
  $Res call(
      {int id,
      String status,
      @JsonKey(name: 'is_participated') bool? isParticipated,
      @JsonKey(name: 'target_dt') DateTime targetDt,
      Restaurant? restaurant,
      ContentRoom? room,
      Review? review,
      List<dynamic>? participants});

  $RestaurantCopyWith<$Res>? get restaurant;
  $ContentRoomCopyWith<$Res>? get room;
  $ReviewCopyWith<$Res>? get review;
}

/// @nodoc
class _$MatchingCopyWithImpl<$Res, $Val extends Matching>
    implements $MatchingCopyWith<$Res> {
  _$MatchingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? isParticipated = freezed,
    Object? targetDt = null,
    Object? restaurant = freezed,
    Object? room = freezed,
    Object? review = freezed,
    Object? participants = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isParticipated: freezed == isParticipated
          ? _value.isParticipated
          : isParticipated // ignore: cast_nullable_to_non_nullable
              as bool?,
      targetDt: null == targetDt
          ? _value.targetDt
          : targetDt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as Restaurant?,
      room: freezed == room
          ? _value.room
          : room // ignore: cast_nullable_to_non_nullable
              as ContentRoom?,
      review: freezed == review
          ? _value.review
          : review // ignore: cast_nullable_to_non_nullable
              as Review?,
      participants: freezed == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ) as $Val);
  }

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RestaurantCopyWith<$Res>? get restaurant {
    if (_value.restaurant == null) {
      return null;
    }

    return $RestaurantCopyWith<$Res>(_value.restaurant!, (value) {
      return _then(_value.copyWith(restaurant: value) as $Val);
    });
  }

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContentRoomCopyWith<$Res>? get room {
    if (_value.room == null) {
      return null;
    }

    return $ContentRoomCopyWith<$Res>(_value.room!, (value) {
      return _then(_value.copyWith(room: value) as $Val);
    });
  }

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReviewCopyWith<$Res>? get review {
    if (_value.review == null) {
      return null;
    }

    return $ReviewCopyWith<$Res>(_value.review!, (value) {
      return _then(_value.copyWith(review: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MatchingImplCopyWith<$Res>
    implements $MatchingCopyWith<$Res> {
  factory _$$MatchingImplCopyWith(
          _$MatchingImpl value, $Res Function(_$MatchingImpl) then) =
      __$$MatchingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String status,
      @JsonKey(name: 'is_participated') bool? isParticipated,
      @JsonKey(name: 'target_dt') DateTime targetDt,
      Restaurant? restaurant,
      ContentRoom? room,
      Review? review,
      List<dynamic>? participants});

  @override
  $RestaurantCopyWith<$Res>? get restaurant;
  @override
  $ContentRoomCopyWith<$Res>? get room;
  @override
  $ReviewCopyWith<$Res>? get review;
}

/// @nodoc
class __$$MatchingImplCopyWithImpl<$Res>
    extends _$MatchingCopyWithImpl<$Res, _$MatchingImpl>
    implements _$$MatchingImplCopyWith<$Res> {
  __$$MatchingImplCopyWithImpl(
      _$MatchingImpl _value, $Res Function(_$MatchingImpl) _then)
      : super(_value, _then);

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? isParticipated = freezed,
    Object? targetDt = null,
    Object? restaurant = freezed,
    Object? room = freezed,
    Object? review = freezed,
    Object? participants = freezed,
  }) {
    return _then(_$MatchingImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isParticipated: freezed == isParticipated
          ? _value.isParticipated
          : isParticipated // ignore: cast_nullable_to_non_nullable
              as bool?,
      targetDt: null == targetDt
          ? _value.targetDt
          : targetDt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as Restaurant?,
      room: freezed == room
          ? _value.room
          : room // ignore: cast_nullable_to_non_nullable
              as ContentRoom?,
      review: freezed == review
          ? _value.review
          : review // ignore: cast_nullable_to_non_nullable
              as Review?,
      participants: freezed == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingImpl implements _Matching {
  const _$MatchingImpl(
      {required this.id,
      required this.status,
      @JsonKey(name: 'is_participated') required this.isParticipated,
      @JsonKey(name: 'target_dt') required this.targetDt,
      required this.restaurant,
      required this.room,
      required this.review,
      final List<dynamic>? participants})
      : _participants = participants;

  factory _$MatchingImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingImplFromJson(json);

  @override
  final int id;
  @override
  final String status;
  @override
  @JsonKey(name: 'is_participated')
  final bool? isParticipated;
  @override
  @JsonKey(name: 'target_dt')
  final DateTime targetDt;
  @override
  final Restaurant? restaurant;
  @override
  final ContentRoom? room;
  @override
  final Review? review;
  final List<dynamic>? _participants;
  @override
  List<dynamic>? get participants {
    final value = _participants;
    if (value == null) return null;
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Matching(id: $id, status: $status, isParticipated: $isParticipated, targetDt: $targetDt, restaurant: $restaurant, room: $room, review: $review, participants: $participants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isParticipated, isParticipated) ||
                other.isParticipated == isParticipated) &&
            (identical(other.targetDt, targetDt) ||
                other.targetDt == targetDt) &&
            (identical(other.restaurant, restaurant) ||
                other.restaurant == restaurant) &&
            (identical(other.room, room) || other.room == room) &&
            (identical(other.review, review) || other.review == review));
            const DeepCollectionEquality()
                .equals(other._participants, _participants));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, status, isParticipated,
      targetDt, restaurant, room, review);

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchingImplCopyWith<_$MatchingImpl> get copyWith =>
      __$$MatchingImplCopyWithImpl<_$MatchingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MatchingImplToJson(
      this,
    );
  }
}

abstract class _Matching implements Matching {
  const factory _Matching(
      {required final int id,
      required final String status,
      @JsonKey(name: 'is_participated') required final bool? isParticipated,
      @JsonKey(name: 'target_dt') required final DateTime targetDt,
      required final Restaurant? restaurant,
      required final ContentRoom? room,
      required final Review? review}) = _$MatchingImpl;

  factory _Matching.fromJson(Map<String, dynamic> json) =
      _$MatchingImpl.fromJson;

  @override
  int get id;
  @override
  String get status;
  @override
  bool? get isParticipated;
  @override
  DateTime get targetDt;
  @override
  Restaurant? get restaurant;
  @override
  ContentRoom? get room;
  @override
  Review? get review;
  @override
  List<dynamic>? get participants;

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingImplCopyWith<_$MatchingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Review _$ReviewFromJson(Map<String, dynamic> json) {
  return _Review.fromJson(json);
}

/// @nodoc
mixin _$Review {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'prefer_id')
  int get preferId => throw _privateConstructorUsedError;
  String get feedback => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Review to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewCopyWith<Review> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewCopyWith<$Res> {
  factory $ReviewCopyWith(Review value, $Res Function(Review) then) =
      _$ReviewCopyWithImpl<$Res, Review>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'prefer_id') int preferId,
      String feedback,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$ReviewCopyWithImpl<$Res, $Val extends Review>
    implements $ReviewCopyWith<$Res> {
  _$ReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? preferId = null,
    Object? feedback = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      preferId: null == preferId
          ? _value.preferId
          : preferId // ignore: cast_nullable_to_non_nullable
              as int,
      feedback: null == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReviewImplCopyWith<$Res> implements $ReviewCopyWith<$Res> {
  factory _$$ReviewImplCopyWith(
          _$ReviewImpl value, $Res Function(_$ReviewImpl) then) =
      __$$ReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'prefer_id') int preferId,
      String feedback,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$ReviewImplCopyWithImpl<$Res>
    extends _$ReviewCopyWithImpl<$Res, _$ReviewImpl>
    implements _$$ReviewImplCopyWith<$Res> {
  __$$ReviewImplCopyWithImpl(
      _$ReviewImpl _value, $Res Function(_$ReviewImpl) _then)
      : super(_value, _then);

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? preferId = null,
    Object? feedback = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$ReviewImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      preferId: null == preferId
          ? _value.preferId
          : preferId // ignore: cast_nullable_to_non_nullable
              as int,
      feedback: null == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReviewImpl implements _Review {
  const _$ReviewImpl(
      {required this.id,
      @JsonKey(name: 'prefer_id') required this.preferId,
      required this.feedback,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$ReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReviewImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'prefer_id')
  final int preferId;
  @override
  final String feedback;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Review(id: $id, preferId: $preferId, feedback: $feedback, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.preferId, preferId) ||
                other.preferId == preferId) &&
            (identical(other.feedback, feedback) ||
                other.feedback == feedback) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, preferId, feedback, createdAt);

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewImplCopyWith<_$ReviewImpl> get copyWith =>
      __$$ReviewImplCopyWithImpl<_$ReviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReviewImplToJson(
      this,
    );
  }
}

abstract class _Review implements Review {
  const factory _Review(
          {required final int id,
          @JsonKey(name: 'prefer_id') required final int preferId,
          required final String feedback,
          @JsonKey(name: 'created_at') required final DateTime? createdAt}) =
      _$ReviewImpl;

  factory _Review.fromJson(Map<String, dynamic> json) = _$ReviewImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'prefer_id')
  int get preferId;
  @override
  String get feedback;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewImplCopyWith<_$ReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContentRoom _$ContentRoomFromJson(Map<String, dynamic> json) {
  return _ContentRoom.fromJson(json);
}

/// @nodoc
mixin _$ContentRoom {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ContentRoom to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContentRoom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentRoomCopyWith<ContentRoom> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentRoomCopyWith<$Res> {
  factory $ContentRoomCopyWith(
          ContentRoom value, $Res Function(ContentRoom) then) =
      _$ContentRoomCopyWithImpl<$Res, ContentRoom>;
  @useResult
  $Res call({int id, @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$ContentRoomCopyWithImpl<$Res, $Val extends ContentRoom>
    implements $ContentRoomCopyWith<$Res> {
  _$ContentRoomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentRoom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ContentRoomImplCopyWith<$Res>
    implements $ContentRoomCopyWith<$Res> {
  factory _$$ContentRoomImplCopyWith(
          _$ContentRoomImpl value, $Res Function(_$ContentRoomImpl) then) =
      __$$ContentRoomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$ContentRoomImplCopyWithImpl<$Res>
    extends _$ContentRoomCopyWithImpl<$Res, _$ContentRoomImpl>
    implements _$$ContentRoomImplCopyWith<$Res> {
  __$$ContentRoomImplCopyWithImpl(
      _$ContentRoomImpl _value, $Res Function(_$ContentRoomImpl) _then)
      : super(_value, _then);

  /// Create a copy of ContentRoom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$ContentRoomImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentRoomImpl implements _ContentRoom {
  const _$ContentRoomImpl({required this.id, required this.createdAt});

  factory _$ContentRoomImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentRoomImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ContentRoom(id: $id, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentRoomImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAt);

  /// Create a copy of ContentRoom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentRoomImplCopyWith<_$ContentRoomImpl> get copyWith =>
      __$$ContentRoomImplCopyWithImpl<_$ContentRoomImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentRoomImplToJson(
      this,
    );
  }
}

abstract class _ContentRoom implements ContentRoom {
  const factory _ContentRoom(
      {required final int id,
      required final DateTime? createdAt}) = _$ContentRoomImpl;

  factory _ContentRoom.fromJson(Map<String, dynamic> json) =
      _$ContentRoomImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of ContentRoom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentRoomImplCopyWith<_$ContentRoomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Restaurant _$RestaurantFromJson(Map<String, dynamic> json) {
  return _Restaurant.fromJson(json);
}

/// @nodoc
mixin _$Restaurant {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'map_key')
  String get mapKey => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_key')
  String get imageKey => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;

  /// Serializes this Restaurant to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RestaurantCopyWith<Restaurant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantCopyWith<$Res> {
  factory $RestaurantCopyWith(
          Restaurant value, $Res Function(Restaurant) then) =
      _$RestaurantCopyWithImpl<$Res, Restaurant>;
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'map_key') String mapKey,
      @JsonKey(name: 'image_key') String imageKey,
      String city,
      String region});
}

/// @nodoc
class _$RestaurantCopyWithImpl<$Res, $Val extends Restaurant>
    implements $RestaurantCopyWith<$Res> {
  _$RestaurantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? mapKey = null,
    Object? imageKey = null,
    Object? city = null,
    Object? region = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      mapKey: null == mapKey
          ? _value.mapKey
          : mapKey // ignore: cast_nullable_to_non_nullable
              as String,
      imageKey: null == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RestaurantImplCopyWith<$Res>
    implements $RestaurantCopyWith<$Res> {
  factory _$$RestaurantImplCopyWith(
          _$RestaurantImpl value, $Res Function(_$RestaurantImpl) then) =
      __$$RestaurantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'map_key') String mapKey,
      @JsonKey(name: 'image_key') String imageKey,
      String city,
      String region});
}

/// @nodoc
class __$$RestaurantImplCopyWithImpl<$Res>
    extends _$RestaurantCopyWithImpl<$Res, _$RestaurantImpl>
    implements _$$RestaurantImplCopyWith<$Res> {
  __$$RestaurantImplCopyWithImpl(
      _$RestaurantImpl _value, $Res Function(_$RestaurantImpl) _then)
      : super(_value, _then);

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? mapKey = null,
    Object? imageKey = null,
    Object? city = null,
    Object? region = null,
  }) {
    return _then(_$RestaurantImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      mapKey: null == mapKey
          ? _value.mapKey
          : mapKey // ignore: cast_nullable_to_non_nullable
              as String,
      imageKey: null == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantImpl implements _Restaurant {
  const _$RestaurantImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'map_key') required this.mapKey,
      @JsonKey(name: 'image_key') required this.imageKey,
      required this.city,
      required this.region});

  factory _$RestaurantImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'map_key')
  final String mapKey;
  @override
  @JsonKey(name: 'image_key')
  final String imageKey;
  @override
  final String city;
  @override
  final String region;

  @override
  String toString() {
    return 'Restaurant(id: $id, name: $name, mapKey: $mapKey, imageKey: $imageKey, city: $city, region: $region)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mapKey, mapKey) || other.mapKey == mapKey) &&
            (identical(other.imageKey, imageKey) ||
                other.imageKey == imageKey) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.region, region) || other.region == region));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, mapKey, imageKey, city, region);

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      __$$RestaurantImplCopyWithImpl<_$RestaurantImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantImplToJson(
      this,
    );
  }
}

abstract class _Restaurant implements Restaurant {
  const factory _Restaurant(
      {required final int id,
      required final String name,
      @JsonKey(name: 'map_key') required final String mapKey,
      @JsonKey(name: 'image_key') required final String imageKey,
      required final String city,
      required final String region}) = _$RestaurantImpl;

  factory _Restaurant.fromJson(Map<String, dynamic> json) =
      _$RestaurantImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'map_key')
  String get mapKey;
  @override
  @JsonKey(name: 'image_key')
  String get imageKey;
  @override
  String get city;
  @override
  String get region;

  /// Create a copy of Restaurant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RestaurantImplCopyWith<_$RestaurantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
