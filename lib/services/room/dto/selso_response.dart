import 'package:freezed_annotation/freezed_annotation.dart';

part 'selso_response.freezed.dart';
part 'selso_response.g.dart';

@freezed
class SelsoResponse with _$SelsoResponse {
  const factory SelsoResponse({
    required Selso data,
  }) = _SelsoResponse;

  factory SelsoResponse.fromJson(Map<String, dynamic> json) =>
      _$SelsoResponseFromJson(json);
}

@freezed
class Selso with _$Selso {
  const factory Selso({
    required Map<String, bool> answer,
    required int id,
    required bool isOpen,
  }) = _Selso;

  factory Selso.fromJson(Map<String, dynamic> json) => _$SelsoFromJson(json);
}
