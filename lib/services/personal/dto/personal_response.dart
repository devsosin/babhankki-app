import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_response.freezed.dart';
part 'personal_response.g.dart';

@freezed
class PersonalResponse with _$PersonalResponse {
  factory PersonalResponse({
    required QuestionData data,
  }) = _PersonalResponse;

  factory PersonalResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonalResponseFromJson(json);
}

@freezed
class QuestionData with _$QuestionData {
  factory QuestionData({
    required List<Question> questions,
  }) = _QuestionData;

  factory QuestionData.fromJson(Map<String, dynamic> json) =>
      _$QuestionDataFromJson(json);
}

@freezed
class Question with _$Question {
  factory Question({
    required int id,
    required String question,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}
