import 'package:freezed_annotation/freezed_annotation.dart';

part 'selso_request.freezed.dart';
part 'selso_request.g.dart';

@freezed
class SelsoRequest with _$SelsoRequest {
  const factory SelsoRequest({
    required Map<String, bool> answer,
  }) = _SelsoRequest;

  factory SelsoRequest.fromJson(Map<String, dynamic> json) =>
      _$SelsoRequestFromJson(json);
}
