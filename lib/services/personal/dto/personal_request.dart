import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_request.freezed.dart';
part 'personal_request.g.dart';

@freezed
class PersonalAnswer with _$PersonalAnswer {
  factory PersonalAnswer({
    required int questionId,
    required int answer,
  }) = _PersonalAnswer;

  factory PersonalAnswer.fromJson(Map<String, dynamic> json) =>
      _$PersonalAnswerFromJson(json);
}
