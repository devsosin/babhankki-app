import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_response.freezed.dart';
part 'personal_response.g.dart';

@freezed
class PersonalResponse with _$PersonalResponse {
  factory PersonalResponse({
    @JsonKey(name: 'data') required List<Question> questions,
  }) = _PersonalResponse;

  factory PersonalResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonalResponseFromJson(json);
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
