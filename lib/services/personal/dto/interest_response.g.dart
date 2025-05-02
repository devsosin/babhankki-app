// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interest_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InterestResponseImpl _$$InterestResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InterestResponseImpl(
      data: InterestData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InterestResponseImplToJson(
        _$InterestResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
    };

_$InterestDataImpl _$$InterestDataImplFromJson(Map<String, dynamic> json) =>
    _$InterestDataImpl(
      interests: (json['interests'] as List<dynamic>)
          .map((e) => InterestCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InterestDataImplToJson(_$InterestDataImpl instance) =>
    <String, dynamic>{
      'interests': instance.interests.map((e) => e.toJson()).toList(),
    };

_$InterestCategoryImpl _$$InterestCategoryImplFromJson(
        Map<String, dynamic> json) =>
    _$InterestCategoryImpl(
      categoryId: (json['category_id'] as num).toInt(),
      categoryName: json['category_name'] as String,
      interests: (json['interests'] as List<dynamic>)
          .map((e) => Interest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InterestCategoryImplToJson(
        _$InterestCategoryImpl instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'interests': instance.interests.map((e) => e.toJson()).toList(),
    };

_$InterestImpl _$$InterestImplFromJson(Map<String, dynamic> json) =>
    _$InterestImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$InterestImplToJson(_$InterestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
