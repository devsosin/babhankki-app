// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interest_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InterestResponse _$InterestResponseFromJson(Map<String, dynamic> json) {
  return _InterestResponse.fromJson(json);
}

/// @nodoc
mixin _$InterestResponse {
  @JsonKey(name: 'data')
  List<InterestCategory> get categories => throw _privateConstructorUsedError;

  /// Serializes this InterestResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InterestResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InterestResponseCopyWith<InterestResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InterestResponseCopyWith<$Res> {
  factory $InterestResponseCopyWith(
          InterestResponse value, $Res Function(InterestResponse) then) =
      _$InterestResponseCopyWithImpl<$Res, InterestResponse>;
  @useResult
  $Res call({@JsonKey(name: 'data') List<InterestCategory> categories});
}

/// @nodoc
class _$InterestResponseCopyWithImpl<$Res, $Val extends InterestResponse>
    implements $InterestResponseCopyWith<$Res> {
  _$InterestResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InterestResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categories = null,
  }) {
    return _then(_value.copyWith(
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<InterestCategory>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InterestResponseImplCopyWith<$Res>
    implements $InterestResponseCopyWith<$Res> {
  factory _$$InterestResponseImplCopyWith(_$InterestResponseImpl value,
          $Res Function(_$InterestResponseImpl) then) =
      __$$InterestResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'data') List<InterestCategory> categories});
}

/// @nodoc
class __$$InterestResponseImplCopyWithImpl<$Res>
    extends _$InterestResponseCopyWithImpl<$Res, _$InterestResponseImpl>
    implements _$$InterestResponseImplCopyWith<$Res> {
  __$$InterestResponseImplCopyWithImpl(_$InterestResponseImpl _value,
      $Res Function(_$InterestResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InterestResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categories = null,
  }) {
    return _then(_$InterestResponseImpl(
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<InterestCategory>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InterestResponseImpl implements _InterestResponse {
  _$InterestResponseImpl(
      {@JsonKey(name: 'data') required final List<InterestCategory> categories})
      : _categories = categories;

  factory _$InterestResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InterestResponseImplFromJson(json);

  final List<InterestCategory> _categories;
  @override
  @JsonKey(name: 'data')
  List<InterestCategory> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  String toString() {
    return 'InterestResponse(categories: $categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InterestResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_categories));

  /// Create a copy of InterestResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InterestResponseImplCopyWith<_$InterestResponseImpl> get copyWith =>
      __$$InterestResponseImplCopyWithImpl<_$InterestResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InterestResponseImplToJson(
      this,
    );
  }
}

abstract class _InterestResponse implements InterestResponse {
  factory _InterestResponse(
          {@JsonKey(name: 'data')
          required final List<InterestCategory> categories}) =
      _$InterestResponseImpl;

  factory _InterestResponse.fromJson(Map<String, dynamic> json) =
      _$InterestResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  List<InterestCategory> get categories;

  /// Create a copy of InterestResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InterestResponseImplCopyWith<_$InterestResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InterestCategory _$InterestCategoryFromJson(Map<String, dynamic> json) {
  return _InterestCategory.fromJson(json);
}

/// @nodoc
mixin _$InterestCategory {
  int get categoryId => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  List<Interest> get interests => throw _privateConstructorUsedError;

  /// Serializes this InterestCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InterestCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InterestCategoryCopyWith<InterestCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InterestCategoryCopyWith<$Res> {
  factory $InterestCategoryCopyWith(
          InterestCategory value, $Res Function(InterestCategory) then) =
      _$InterestCategoryCopyWithImpl<$Res, InterestCategory>;
  @useResult
  $Res call({int categoryId, String categoryName, List<Interest> interests});
}

/// @nodoc
class _$InterestCategoryCopyWithImpl<$Res, $Val extends InterestCategory>
    implements $InterestCategoryCopyWith<$Res> {
  _$InterestCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InterestCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? interests = null,
  }) {
    return _then(_value.copyWith(
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      interests: null == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InterestCategoryImplCopyWith<$Res>
    implements $InterestCategoryCopyWith<$Res> {
  factory _$$InterestCategoryImplCopyWith(_$InterestCategoryImpl value,
          $Res Function(_$InterestCategoryImpl) then) =
      __$$InterestCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int categoryId, String categoryName, List<Interest> interests});
}

/// @nodoc
class __$$InterestCategoryImplCopyWithImpl<$Res>
    extends _$InterestCategoryCopyWithImpl<$Res, _$InterestCategoryImpl>
    implements _$$InterestCategoryImplCopyWith<$Res> {
  __$$InterestCategoryImplCopyWithImpl(_$InterestCategoryImpl _value,
      $Res Function(_$InterestCategoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of InterestCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? interests = null,
  }) {
    return _then(_$InterestCategoryImpl(
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      interests: null == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InterestCategoryImpl implements _InterestCategory {
  _$InterestCategoryImpl(
      {required this.categoryId,
      required this.categoryName,
      required final List<Interest> interests})
      : _interests = interests;

  factory _$InterestCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$InterestCategoryImplFromJson(json);

  @override
  final int categoryId;
  @override
  final String categoryName;
  final List<Interest> _interests;
  @override
  List<Interest> get interests {
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_interests);
  }

  @override
  String toString() {
    return 'InterestCategory(categoryId: $categoryId, categoryName: $categoryName, interests: $interests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InterestCategoryImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, categoryId, categoryName,
      const DeepCollectionEquality().hash(_interests));

  /// Create a copy of InterestCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InterestCategoryImplCopyWith<_$InterestCategoryImpl> get copyWith =>
      __$$InterestCategoryImplCopyWithImpl<_$InterestCategoryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InterestCategoryImplToJson(
      this,
    );
  }
}

abstract class _InterestCategory implements InterestCategory {
  factory _InterestCategory(
      {required final int categoryId,
      required final String categoryName,
      required final List<Interest> interests}) = _$InterestCategoryImpl;

  factory _InterestCategory.fromJson(Map<String, dynamic> json) =
      _$InterestCategoryImpl.fromJson;

  @override
  int get categoryId;
  @override
  String get categoryName;
  @override
  List<Interest> get interests;

  /// Create a copy of InterestCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InterestCategoryImplCopyWith<_$InterestCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Interest _$InterestFromJson(Map<String, dynamic> json) {
  return _Interest.fromJson(json);
}

/// @nodoc
mixin _$Interest {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this Interest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InterestCopyWith<Interest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InterestCopyWith<$Res> {
  factory $InterestCopyWith(Interest value, $Res Function(Interest) then) =
      _$InterestCopyWithImpl<$Res, Interest>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$InterestCopyWithImpl<$Res, $Val extends Interest>
    implements $InterestCopyWith<$Res> {
  _$InterestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InterestImplCopyWith<$Res>
    implements $InterestCopyWith<$Res> {
  factory _$$InterestImplCopyWith(
          _$InterestImpl value, $Res Function(_$InterestImpl) then) =
      __$$InterestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$InterestImplCopyWithImpl<$Res>
    extends _$InterestCopyWithImpl<$Res, _$InterestImpl>
    implements _$$InterestImplCopyWith<$Res> {
  __$$InterestImplCopyWithImpl(
      _$InterestImpl _value, $Res Function(_$InterestImpl) _then)
      : super(_value, _then);

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$InterestImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InterestImpl implements _Interest {
  _$InterestImpl({required this.id, required this.name});

  factory _$InterestImpl.fromJson(Map<String, dynamic> json) =>
      _$$InterestImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'Interest(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InterestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
      __$$InterestImplCopyWithImpl<_$InterestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InterestImplToJson(
      this,
    );
  }
}

abstract class _Interest implements Interest {
  factory _Interest({required final int id, required final String name}) =
      _$InterestImpl;

  factory _Interest.fromJson(Map<String, dynamic> json) =
      _$InterestImpl.fromJson;

  @override
  int get id;
  @override
  String get name;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
