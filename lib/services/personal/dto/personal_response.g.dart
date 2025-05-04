// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalResponseImpl _$$PersonalResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalResponseImpl(
      data: QuestionData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PersonalResponseImplToJson(
        _$PersonalResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$QuestionDataImpl _$$QuestionDataImplFromJson(Map<String, dynamic> json) =>
    _$QuestionDataImpl(
      questions: (json['questions'] as List<dynamic>)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$QuestionDataImplToJson(_$QuestionDataImpl instance) =>
    <String, dynamic>{
      'questions': instance.questions.map((e) => e.toJson()).toList(),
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
