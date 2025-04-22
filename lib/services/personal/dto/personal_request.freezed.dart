// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PersonalAnswer _$PersonalAnswerFromJson(Map<String, dynamic> json) {
  return _PersonalAnswer.fromJson(json);
}

/// @nodoc
mixin _$PersonalAnswer {
  int get questionId => throw _privateConstructorUsedError;
  int get answer => throw _privateConstructorUsedError;

  /// Serializes this PersonalAnswer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PersonalAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PersonalAnswerCopyWith<PersonalAnswer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalAnswerCopyWith<$Res> {
  factory $PersonalAnswerCopyWith(
          PersonalAnswer value, $Res Function(PersonalAnswer) then) =
      _$PersonalAnswerCopyWithImpl<$Res, PersonalAnswer>;
  @useResult
  $Res call({int questionId, int answer});
}

/// @nodoc
class _$PersonalAnswerCopyWithImpl<$Res, $Val extends PersonalAnswer>
    implements $PersonalAnswerCopyWith<$Res> {
  _$PersonalAnswerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PersonalAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? answer = null,
  }) {
    return _then(_value.copyWith(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalAnswerImplCopyWith<$Res>
    implements $PersonalAnswerCopyWith<$Res> {
  factory _$$PersonalAnswerImplCopyWith(_$PersonalAnswerImpl value,
          $Res Function(_$PersonalAnswerImpl) then) =
      __$$PersonalAnswerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int questionId, int answer});
}

/// @nodoc
class __$$PersonalAnswerImplCopyWithImpl<$Res>
    extends _$PersonalAnswerCopyWithImpl<$Res, _$PersonalAnswerImpl>
    implements _$$PersonalAnswerImplCopyWith<$Res> {
  __$$PersonalAnswerImplCopyWithImpl(
      _$PersonalAnswerImpl _value, $Res Function(_$PersonalAnswerImpl) _then)
      : super(_value, _then);

  /// Create a copy of PersonalAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? answer = null,
  }) {
    return _then(_$PersonalAnswerImpl(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalAnswerImpl implements _PersonalAnswer {
  _$PersonalAnswerImpl({required this.questionId, required this.answer});

  factory _$PersonalAnswerImpl.fromJson(Map<String, dynamic> json) =>
      _$$PersonalAnswerImplFromJson(json);

  @override
  final int questionId;
  @override
  final int answer;

  @override
  String toString() {
    return 'PersonalAnswer(questionId: $questionId, answer: $answer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalAnswerImpl &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.answer, answer) || other.answer == answer));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, questionId, answer);

  /// Create a copy of PersonalAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalAnswerImplCopyWith<_$PersonalAnswerImpl> get copyWith =>
      __$$PersonalAnswerImplCopyWithImpl<_$PersonalAnswerImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalAnswerImplToJson(
      this,
    );
  }
}

abstract class _PersonalAnswer implements PersonalAnswer {
  factory _PersonalAnswer(
      {required final int questionId,
      required final int answer}) = _$PersonalAnswerImpl;

  factory _PersonalAnswer.fromJson(Map<String, dynamic> json) =
      _$PersonalAnswerImpl.fromJson;

  @override
  int get questionId;
  @override
  int get answer;

  /// Create a copy of PersonalAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PersonalAnswerImplCopyWith<_$PersonalAnswerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
