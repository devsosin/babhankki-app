// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'matching_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MatchingResponseImpl _$$MatchingResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MatchingResponseImpl(
      matchings: (json['data'] as List<dynamic>)
          .map((e) => Matching.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MatchingResponseImplToJson(
        _$MatchingResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.matchings.map((e) => e.toJson()).toList(),
    };

_$MatchingImpl _$$MatchingImplFromJson(Map<String, dynamic> json) =>
    _$MatchingImpl(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      isParticipated: json['is_participated'] as bool,
      targetDt: DateTime.parse(json['target_dt'] as String),
      restaurant: json['restaurant'] == null
          ? null
          : Restaurant.fromJson(json['restaurant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MatchingImplToJson(_$MatchingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'is_participated': instance.isParticipated,
      'target_dt': instance.targetDt.toIso8601String(),
      'restaurant': instance.restaurant?.toJson(),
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
