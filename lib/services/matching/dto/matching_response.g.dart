// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'matching_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MatchingResponseImpl _$$MatchingResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MatchingResponseImpl(
      data: MatchingData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      timestamp: json['timestamp'] as String?,
    );

Map<String, dynamic> _$$MatchingResponseImplToJson(
        _$MatchingResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'message': instance.message,
      'timestamp': instance.timestamp,
    };

_$MatchingDataImpl _$$MatchingDataImplFromJson(Map<String, dynamic> json) =>
    _$MatchingDataImpl(
      matchings: (json['matchings'] as List<dynamic>)
          .map((e) => Matching.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MatchingDataImplToJson(_$MatchingDataImpl instance) =>
    <String, dynamic>{
      'matchings': instance.matchings.map((e) => e.toJson()).toList(),
    };

_$MatchingDetailResponseImpl _$$MatchingDetailResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MatchingDetailResponseImpl(
      matching: Matching.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MatchingDetailResponseImplToJson(
        _$MatchingDetailResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.matching.toJson(),
    };

_$MatchingImpl _$$MatchingImplFromJson(Map<String, dynamic> json) =>
    _$MatchingImpl(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      isParticipated: json['is_participated'] as bool?,
      targetDt: DateTime.parse(json['target_dt'] as String),
      restaurant: json['restaurant'] == null
          ? null
          : Restaurant.fromJson(json['restaurant'] as Map<String, dynamic>),
      chatRoom: json['chat_room'] == null
          ? null
          : ChatRoom.fromJson(json['chat_room'] as Map<String, dynamic>),
      review: json['review'] == null
          ? null
          : Review.fromJson(json['review'] as Map<String, dynamic>),
      participants: json['participants'] as List<dynamic>?,
    );

Map<String, dynamic> _$$MatchingImplToJson(_$MatchingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'is_participated': instance.isParticipated,
      'target_dt': instance.targetDt.toIso8601String(),
      'restaurant': instance.restaurant?.toJson(),
      'chat_room': instance.chatRoom?.toJson(),
      'review': instance.review?.toJson(),
      'participants': instance.participants,
    };

_$ReviewImpl _$$ReviewImplFromJson(Map<String, dynamic> json) => _$ReviewImpl(
      id: (json['id'] as num).toInt(),
      preferId: (json['prefer_id'] as num).toInt(),
      feedback: json['feedback'] as String,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ReviewImplToJson(_$ReviewImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prefer_id': instance.preferId,
      'feedback': instance.feedback,
      'created_at': instance.createdAt?.toIso8601String(),
    };

_$ChatRoomImpl _$$ChatRoomImplFromJson(Map<String, dynamic> json) =>
    _$ChatRoomImpl(
      id: (json['id'] as num).toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ChatRoomImplToJson(_$ChatRoomImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt?.toIso8601String(),
    };

_$RestaurantImpl _$$RestaurantImplFromJson(Map<String, dynamic> json) =>
    _$RestaurantImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      mapKey: json['map_key'] as String,
      imageKey: json['image_key'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
    );

Map<String, dynamic> _$$RestaurantImplToJson(_$RestaurantImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'map_key': instance.mapKey,
      'image_key': instance.imageKey,
      'city': instance.city,
      'region': instance.region,
    };
