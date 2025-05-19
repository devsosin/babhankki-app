import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_response.freezed.dart';
part 'question_response.g.dart';

@freezed
class QuestionResponse with _$QuestionResponse {
  const factory QuestionResponse({
    required QuestionData data,
  }) = _QuestionResponse;

  factory QuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionResponseFromJson(json);
}

@freezed
class QuestionData with _$QuestionData {
  const factory QuestionData({
    required List<Question> questions,
  }) = _QuestionData;

  factory QuestionData.fromJson(Map<String, dynamic> json) =>
      _$QuestionDataFromJson(json);
}

@freezed
class Question with _$Question {
  const factory Question({
    required int id,
    required String question,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}

@freezed
class VoteResponse with _$VoteResponse {
  const factory VoteResponse({
    required VoteData data,
  }) = _VoteResponse;

  factory VoteResponse.fromJson(Map<String, dynamic> json) =>
      _$VoteResponseFromJson(json);
}

@freezed
class VoteData with _$VoteData {
  const factory VoteData({
    required List<Vote> answers,
  }) = _VoteData;

  factory VoteData.fromJson(Map<String, dynamic> json) =>
      _$VoteDataFromJson(json);
}

@freezed
class Vote with _$Vote {
  const factory Vote({
    required int userId,
    required int answer,
  }) = _Vote;

  factory Vote.fromJson(Map<String, dynamic> json) => _$VoteFromJson(json);
}
