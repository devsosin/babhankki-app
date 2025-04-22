// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UploadResponse _$UploadResponseFromJson(Map<String, dynamic> json) {
  return _UploadResponse.fromJson(json);
}

/// @nodoc
mixin _$UploadResponse {
  @JsonKey(name: 'data')
  List<PresignedUrl> get presignedUrls => throw _privateConstructorUsedError;

  /// Serializes this UploadResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UploadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UploadResponseCopyWith<UploadResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadResponseCopyWith<$Res> {
  factory $UploadResponseCopyWith(
          UploadResponse value, $Res Function(UploadResponse) then) =
      _$UploadResponseCopyWithImpl<$Res, UploadResponse>;
  @useResult
  $Res call({@JsonKey(name: 'data') List<PresignedUrl> presignedUrls});
}

/// @nodoc
class _$UploadResponseCopyWithImpl<$Res, $Val extends UploadResponse>
    implements $UploadResponseCopyWith<$Res> {
  _$UploadResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? presignedUrls = null,
  }) {
    return _then(_value.copyWith(
      presignedUrls: null == presignedUrls
          ? _value.presignedUrls
          : presignedUrls // ignore: cast_nullable_to_non_nullable
              as List<PresignedUrl>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UploadResponseImplCopyWith<$Res>
    implements $UploadResponseCopyWith<$Res> {
  factory _$$UploadResponseImplCopyWith(_$UploadResponseImpl value,
          $Res Function(_$UploadResponseImpl) then) =
      __$$UploadResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'data') List<PresignedUrl> presignedUrls});
}

/// @nodoc
class __$$UploadResponseImplCopyWithImpl<$Res>
    extends _$UploadResponseCopyWithImpl<$Res, _$UploadResponseImpl>
    implements _$$UploadResponseImplCopyWith<$Res> {
  __$$UploadResponseImplCopyWithImpl(
      _$UploadResponseImpl _value, $Res Function(_$UploadResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? presignedUrls = null,
  }) {
    return _then(_$UploadResponseImpl(
      presignedUrls: null == presignedUrls
          ? _value._presignedUrls
          : presignedUrls // ignore: cast_nullable_to_non_nullable
              as List<PresignedUrl>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UploadResponseImpl implements _UploadResponse {
  const _$UploadResponseImpl(
      {@JsonKey(name: 'data') required final List<PresignedUrl> presignedUrls})
      : _presignedUrls = presignedUrls;

  factory _$UploadResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UploadResponseImplFromJson(json);

  final List<PresignedUrl> _presignedUrls;
  @override
  @JsonKey(name: 'data')
  List<PresignedUrl> get presignedUrls {
    if (_presignedUrls is EqualUnmodifiableListView) return _presignedUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_presignedUrls);
  }

  @override
  String toString() {
    return 'UploadResponse(presignedUrls: $presignedUrls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._presignedUrls, _presignedUrls));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_presignedUrls));

  /// Create a copy of UploadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadResponseImplCopyWith<_$UploadResponseImpl> get copyWith =>
      __$$UploadResponseImplCopyWithImpl<_$UploadResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UploadResponseImplToJson(
      this,
    );
  }
}

abstract class _UploadResponse implements UploadResponse {
  const factory _UploadResponse(
      {@JsonKey(name: 'data')
      required final List<PresignedUrl> presignedUrls}) = _$UploadResponseImpl;

  factory _UploadResponse.fromJson(Map<String, dynamic> json) =
      _$UploadResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  List<PresignedUrl> get presignedUrls;

  /// Create a copy of UploadResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadResponseImplCopyWith<_$UploadResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PresignedUrl _$PresignedUrlFromJson(Map<String, dynamic> json) {
  return _PresignedUrl.fromJson(json);
}

/// @nodoc
mixin _$PresignedUrl {
  int get id => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this PresignedUrl to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PresignedUrl
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PresignedUrlCopyWith<PresignedUrl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresignedUrlCopyWith<$Res> {
  factory $PresignedUrlCopyWith(
          PresignedUrl value, $Res Function(PresignedUrl) then) =
      _$PresignedUrlCopyWithImpl<$Res, PresignedUrl>;
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class _$PresignedUrlCopyWithImpl<$Res, $Val extends PresignedUrl>
    implements $PresignedUrlCopyWith<$Res> {
  _$PresignedUrlCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PresignedUrl
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PresignedUrlImplCopyWith<$Res>
    implements $PresignedUrlCopyWith<$Res> {
  factory _$$PresignedUrlImplCopyWith(
          _$PresignedUrlImpl value, $Res Function(_$PresignedUrlImpl) then) =
      __$$PresignedUrlImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class __$$PresignedUrlImplCopyWithImpl<$Res>
    extends _$PresignedUrlCopyWithImpl<$Res, _$PresignedUrlImpl>
    implements _$$PresignedUrlImplCopyWith<$Res> {
  __$$PresignedUrlImplCopyWithImpl(
      _$PresignedUrlImpl _value, $Res Function(_$PresignedUrlImpl) _then)
      : super(_value, _then);

  /// Create a copy of PresignedUrl
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
  }) {
    return _then(_$PresignedUrlImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PresignedUrlImpl implements _PresignedUrl {
  const _$PresignedUrlImpl({required this.id, required this.url});

  factory _$PresignedUrlImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresignedUrlImplFromJson(json);

  @override
  final int id;
  @override
  final String url;

  @override
  String toString() {
    return 'PresignedUrl(id: $id, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresignedUrlImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, url);

  /// Create a copy of PresignedUrl
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PresignedUrlImplCopyWith<_$PresignedUrlImpl> get copyWith =>
      __$$PresignedUrlImplCopyWithImpl<_$PresignedUrlImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PresignedUrlImplToJson(
      this,
    );
  }
}

abstract class _PresignedUrl implements PresignedUrl {
  const factory _PresignedUrl(
      {required final int id, required final String url}) = _$PresignedUrlImpl;

  factory _PresignedUrl.fromJson(Map<String, dynamic> json) =
      _$PresignedUrlImpl.fromJson;

  @override
  int get id;
  @override
  String get url;

  /// Create a copy of PresignedUrl
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PresignedUrlImplCopyWith<_$PresignedUrlImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
