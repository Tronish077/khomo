// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'propertiesmodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Propertiesmodel _$PropertiesmodelFromJson(Map<String, dynamic> json) =>
    _Propertiesmodel(
      imageUrls: (json['image_urls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      id: json['id'] as String,
      listingType: $enumDecode(_$ListingTypeEnumMap, json['listing_type']),
      providerId: json['provider_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$PropertyTypeEnumMap, json['type']),
      price: (json['price'] as num).toInt(),
      city: json['city'] as String,
      area: json['area'] as String,
      bedrooms: (json['bedrooms'] as num?)?.toInt(),
      roomCapacity: (json['room_capacity'] as num?)?.toInt(),
      rooms: (json['rooms'] as num?)?.toInt(),
      landType: $enumDecodeNullable(_$LandTypeEnumMap, json['land_type']),
      unit: $enumDecodeNullable(_$LandSizeUnitEnumMap, json['unit']),
      size: (json['size'] as num?)?.toDouble(),
      bathrooms: (json['bathrooms'] as num?)?.toInt(),
      amenities:
          (json['amenities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isAvailable: json['is_available'] as bool? ?? true,
      featured: json['featured'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$PropertiesmodelToJson(_Propertiesmodel instance) =>
    <String, dynamic>{
      'image_urls': instance.imageUrls,
      'id': instance.id,
      'listing_type': _$ListingTypeEnumMap[instance.listingType]!,
      'provider_id': instance.providerId,
      'title': instance.title,
      'description': instance.description,
      'type': _$PropertyTypeEnumMap[instance.type]!,
      'price': instance.price,
      'city': instance.city,
      'area': instance.area,
      'bedrooms': instance.bedrooms,
      'room_capacity': instance.roomCapacity,
      'rooms': instance.rooms,
      'land_type': _$LandTypeEnumMap[instance.landType],
      'unit': _$LandSizeUnitEnumMap[instance.unit],
      'size': instance.size,
      'bathrooms': instance.bathrooms,
      'amenities': instance.amenities,
      'is_available': instance.isAvailable,
      'featured': instance.featured,
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$ListingTypeEnumMap = {
  ListingType.sale: 'sale',
  ListingType.rent: 'rent',
};

const _$PropertyTypeEnumMap = {
  PropertyType.house: 'house',
  PropertyType.land: 'land',
  PropertyType.hostel: 'hostel',
  PropertyType.quarters: 'quarters',
};

const _$LandTypeEnumMap = {
  LandType.residential: 'residential',
  LandType.commercial: 'commercial',
  LandType.agricultural: 'agricultural',
  LandType.industrial: 'industrial',
};

const _$LandSizeUnitEnumMap = {
  LandSizeUnit.sqFt: 'sqFt',
  LandSizeUnit.sqM: 'sqM',
  LandSizeUnit.acre: 'acre',
  LandSizeUnit.hectare: 'hectare',
};
