// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalAnswerImpl _$$PersonalAnswerImplFromJson(Map<String, dynamic> json) =>
    _$PersonalAnswerImpl(
      questionId: (json['question_id'] as num).toInt(),
      answer: (json['answer'] as num).toInt(),
    );

Map<String, dynamic> _$$PersonalAnswerImplToJson(
        _$PersonalAnswerImpl instance) =>
    <String, dynamic>{
      'question_id': instance.questionId,
      'answer': instance.answer,
    };
