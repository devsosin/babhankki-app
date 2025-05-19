// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomResponseImpl _$$RoomResponseImplFromJson(Map<String, dynamic> json) =>
    _$RoomResponseImpl(
      data: Room.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RoomResponseImplToJson(_$RoomResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$RoomImpl _$$RoomImplFromJson(Map<String, dynamic> json) => _$RoomImpl(
      contents:
          (json['contents'] as List<dynamic>).map((e) => e as String).toList(),
      numbers: Map<String, int>.from(json['numbers'] as Map),
    );

Map<String, dynamic> _$$RoomImplToJson(_$RoomImpl instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'numbers': instance.numbers,
    };
