import 'package:freezed_annotation/freezed_annotation.dart';

part 'room_response.freezed.dart';
part 'room_response.g.dart';

@freezed
class RoomResponse with _$RoomResponse {
  const factory RoomResponse({
    required Room data,
  }) = _RoomResponse;

  factory RoomResponse.fromJson(Map<String, dynamic> json) =>
      _$RoomResponseFromJson(json);
}

@freezed
class Room with _$Room {
  const factory Room({
    required List<String> contents,
    required Map<String, int> numbers,
  }) = _Room;

  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);
}
