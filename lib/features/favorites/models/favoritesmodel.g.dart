// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favoritesmodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Favoritesmodel _$FavoritesmodelFromJson(Map<String, dynamic> json) =>
    _Favoritesmodel(
      id: json['id'] as String,
      consumer_id: json['consumer_id'] as String,
      property_id: json['property_id'] as String,
      created_at: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$FavoritesmodelToJson(_Favoritesmodel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'consumer_id': instance.consumer_id,
      'property_id': instance.property_id,
      'created_at': instance.created_at.toIso8601String(),
    };
