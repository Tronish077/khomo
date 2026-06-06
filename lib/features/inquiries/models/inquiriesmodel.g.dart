// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inquiriesmodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Inquiriesmodel _$InquiriesmodelFromJson(Map<String, dynamic> json) =>
    _Inquiriesmodel(
      id: (json['id'] as num).toInt(),
      property_id: json['property_id'] as String,
      consumer_id: json['consumer_id'] as String,
      message: json['message'] as String?,
      created_at: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$InquiriesmodelToJson(_Inquiriesmodel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'property_id': instance.property_id,
      'consumer_id': instance.consumer_id,
      'message': instance.message,
      'created_at': instance.created_at.toIso8601String(),
    };
