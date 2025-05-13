// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selso_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SelsoResponseImpl _$$SelsoResponseImplFromJson(Map<String, dynamic> json) =>
    _$SelsoResponseImpl(
      data: Selso.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SelsoResponseImplToJson(_$SelsoResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$SelsoImpl _$$SelsoImplFromJson(Map<String, dynamic> json) => _$SelsoImpl(
      answer: Map<String, bool>.from(json['answer'] as Map),
      id: (json['id'] as num).toInt(),
      isOpen: json['is_open'] as bool,
    );

Map<String, dynamic> _$$SelsoImplToJson(_$SelsoImpl instance) =>
    <String, dynamic>{
      'answer': instance.answer,
      'id': instance.id,
      'is_open': instance.isOpen,
    };

_$SelsoAnswerResponseImpl _$$SelsoAnswerResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SelsoAnswerResponseImpl(
      data: SelsoAnswer.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SelsoAnswerResponseImplToJson(
        _$SelsoAnswerResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$SelsoAnswerImpl _$$SelsoAnswerImplFromJson(Map<String, dynamic> json) =>
    _$SelsoAnswerImpl(
      answer: json['answer'] as String,
      id: (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$$SelsoAnswerImplToJson(_$SelsoAnswerImpl instance) =>
    <String, dynamic>{
      'answer': instance.answer,
      'id': instance.id,
    };
