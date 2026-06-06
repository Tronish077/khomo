// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'propertyimage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Propertyimage _$PropertyimageFromJson(Map<String, dynamic> json) =>
    _Propertyimage(
      id: json['id'] as String,
      property_id: json['property_id'] as String,
      image_url: json['image_url'] as String,
      sort_order: (json['sort_order'] as num).toInt(),
      created_at: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$PropertyimageToJson(_Propertyimage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'property_id': instance.property_id,
      'image_url': instance.image_url,
      'sort_order': instance.sort_order,
      'created_at': instance.created_at.toIso8601String(),
    };
