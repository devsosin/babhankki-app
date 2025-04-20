// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalResponseImpl _$$PersonalResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalResponseImpl(
      questions: (json['data'] as List<dynamic>)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PersonalResponseImplToJson(
        _$PersonalResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.questions.map((e) => e.toJson()).toList(),
    };

_$QuestionImpl _$$QuestionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionImpl(
      id: (json['id'] as num).toInt(),
      question: json['question'] as String,
    );

Map<String, dynamic> _$$QuestionImplToJson(_$QuestionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
    };
