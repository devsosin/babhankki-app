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
  @JsonKey(name: 'data')
  List<Matching> get matchings => throw _privateConstructorUsedError;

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
  $Res call({@JsonKey(name: 'data') List<Matching> matchings});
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
abstract class _$$MatchingResponseImplCopyWith<$Res>
    implements $MatchingResponseCopyWith<$Res> {
  factory _$$MatchingResponseImplCopyWith(_$MatchingResponseImpl value,
          $Res Function(_$MatchingResponseImpl) then) =
      __$$MatchingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'data') List<Matching> matchings});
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
    Object? matchings = null,
  }) {
    return _then(_$MatchingResponseImpl(
      matchings: null == matchings
          ? _value._matchings
          : matchings // ignore: cast_nullable_to_non_nullable
              as List<Matching>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingResponseImpl implements _MatchingResponse {
  const _$MatchingResponseImpl(
      {@JsonKey(name: 'data') required final List<Matching> matchings})
      : _matchings = matchings;

  factory _$MatchingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingResponseImplFromJson(json);

  final List<Matching> _matchings;
  @override
  @JsonKey(name: 'data')
  List<Matching> get matchings {
    if (_matchings is EqualUnmodifiableListView) return _matchings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matchings);
  }

  @override
  String toString() {
    return 'MatchingResponse(matchings: $matchings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchingResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._matchings, _matchings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_matchings));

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
  const factory _MatchingResponse(
          {@JsonKey(name: 'data') required final List<Matching> matchings}) =
      _$MatchingResponseImpl;

  factory _MatchingResponse.fromJson(Map<String, dynamic> json) =
      _$MatchingResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  List<Matching> get matchings;

  /// Create a copy of MatchingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingResponseImplCopyWith<_$MatchingResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Matching _$MatchingFromJson(Map<String, dynamic> json) {
  return _Matching.fromJson(json);
}

/// @nodoc
mixin _$Matching {
  int get id => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get isParticipated => throw _privateConstructorUsedError;
  DateTime get targetDt => throw _privateConstructorUsedError;
  Restaurant? get restaurant => throw _privateConstructorUsedError;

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
      bool isParticipated,
      DateTime targetDt,
      Restaurant? restaurant});

  $RestaurantCopyWith<$Res>? get restaurant;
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
    Object? isParticipated = null,
    Object? targetDt = null,
    Object? restaurant = freezed,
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
      isParticipated: null == isParticipated
          ? _value.isParticipated
          : isParticipated // ignore: cast_nullable_to_non_nullable
              as bool,
      targetDt: null == targetDt
          ? _value.targetDt
          : targetDt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as Restaurant?,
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
      bool isParticipated,
      DateTime targetDt,
      Restaurant? restaurant});

  @override
  $RestaurantCopyWith<$Res>? get restaurant;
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
    Object? isParticipated = null,
    Object? targetDt = null,
    Object? restaurant = freezed,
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
      isParticipated: null == isParticipated
          ? _value.isParticipated
          : isParticipated // ignore: cast_nullable_to_non_nullable
              as bool,
      targetDt: null == targetDt
          ? _value.targetDt
          : targetDt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as Restaurant?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MatchingImpl implements _Matching {
  const _$MatchingImpl(
      {required this.id,
      required this.status,
      required this.isParticipated,
      required this.targetDt,
      required this.restaurant});

  factory _$MatchingImpl.fromJson(Map<String, dynamic> json) =>
      _$$MatchingImplFromJson(json);

  @override
  final int id;
  @override
  final String status;
  @override
  final bool isParticipated;
  @override
  final DateTime targetDt;
  @override
  final Restaurant? restaurant;

  @override
  String toString() {
    return 'Matching(id: $id, status: $status, isParticipated: $isParticipated, targetDt: $targetDt, restaurant: $restaurant)';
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
                other.restaurant == restaurant));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, status, isParticipated, targetDt, restaurant);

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
      required final bool isParticipated,
      required final DateTime targetDt,
      required final Restaurant? restaurant}) = _$MatchingImpl;

  factory _Matching.fromJson(Map<String, dynamic> json) =
      _$MatchingImpl.fromJson;

  @override
  int get id;
  @override
  String get status;
  @override
  bool get isParticipated;
  @override
  DateTime get targetDt;
  @override
  Restaurant? get restaurant;

  /// Create a copy of Matching
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchingImplCopyWith<_$MatchingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Restaurant _$RestaurantFromJson(Map<String, dynamic> json) {
  return _Restaurant.fromJson(json);
}

/// @nodoc
mixin _$Restaurant {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get mapKey => throw _privateConstructorUsedError;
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
      String mapKey,
      String imageKey,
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
      String mapKey,
      String imageKey,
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
      required this.mapKey,
      required this.imageKey,
      required this.city,
      required this.region});

  factory _$RestaurantImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String mapKey;
  @override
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
      required final String mapKey,
      required final String imageKey,
      required final String city,
      required final String region}) = _$RestaurantImpl;

  factory _Restaurant.fromJson(Map<String, dynamic> json) =
      _$RestaurantImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get mapKey;
  @override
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
