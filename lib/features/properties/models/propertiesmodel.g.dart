// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'propertiesmodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Propertiesmodel _$PropertiesmodelFromJson(Map<String, dynamic> json) =>
    _Propertiesmodel(
      imageUrls: (json['imageUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      id: json['id'] as String,
      providerId: json['providerId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$PropertyTypeEnumMap, json['type']),
      price: (json['price'] as num).toDouble(),
      city: json['city'] as String,
      area: json['area'] as String,
      address: json['address'] as String,
      bedrooms: (json['bedrooms'] as num?)?.toInt(),
      roomCapacity: (json['roomCapacity'] as num?)?.toInt(),
      rooms: (json['rooms'] as num?)?.toInt(),
      selfContained: json['selfContained'] as bool?,
      meals: json['meals'] as bool?,
      wifi: json['wifi'] as bool?,
      unit: $enumDecodeNullable(_$LandSizeUnitEnumMap, json['unit']),
      size: (json['size'] as num?)?.toDouble(),
      bathrooms: (json['bathrooms'] as num?)?.toInt(),
      isAvailable: json['isAvailable'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$PropertiesmodelToJson(_Propertiesmodel instance) =>
    <String, dynamic>{
      'imageUrls': instance.imageUrls,
      'id': instance.id,
      'providerId': instance.providerId,
      'title': instance.title,
      'description': instance.description,
      'type': _$PropertyTypeEnumMap[instance.type]!,
      'price': instance.price,
      'city': instance.city,
      'area': instance.area,
      'address': instance.address,
      'bedrooms': instance.bedrooms,
      'roomCapacity': instance.roomCapacity,
      'rooms': instance.rooms,
      'selfContained': instance.selfContained,
      'meals': instance.meals,
      'wifi': instance.wifi,
      'unit': _$LandSizeUnitEnumMap[instance.unit],
      'size': instance.size,
      'bathrooms': instance.bathrooms,
      'isAvailable': instance.isAvailable,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$PropertyTypeEnumMap = {
  PropertyType.House: 'House',
  PropertyType.Land: 'Land',
  PropertyType.Hostel: 'Hostel',
  PropertyType.Quarters: 'Quarters',
  PropertyType.Apartment: 'Apartment',
};

const _$LandSizeUnitEnumMap = {
  LandSizeUnit.sqFt: 'sqFt',
  LandSizeUnit.sqM: 'sqM',
  LandSizeUnit.acre: 'acre',
  LandSizeUnit.hectare: 'hectare',
};
