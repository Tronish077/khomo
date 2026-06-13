import 'package:freezed_annotation/freezed_annotation.dart';

part 'propertiesmodel.freezed.dart';
part 'propertiesmodel.g.dart';

enum PropertyType{
  house, land, hostel, quarters
}

enum LandType {
  residential,
  commercial,
  agricultural,
  industrial,
}

enum ListingType{
  sale,
  rent
}

enum LandSizeUnit {
  sqFt,
  sqM,
  acre,
  hectare,
}

@freezed
abstract class Propertiesmodel with _$Propertiesmodel{
  const factory Propertiesmodel({
    @JsonKey(name: 'image_urls') required List<String> imageUrls,
    required String id,
    @JsonKey(name: 'listing_type') required ListingType listingType,
    @JsonKey(name: 'provider_id') required String providerId,
    required String title,
    required String description,
    required PropertyType type,
    required int price,
    required String city,
    required String area,
    int? bedrooms,
    @JsonKey(name: 'room_capacity') int? roomCapacity,
    int? rooms,
    @JsonKey(name: 'land_type') LandType? landType,
    LandSizeUnit? unit,
    double? size,
    int? bathrooms,
    @Default([]) List<String> amenities,
    @JsonKey(name: 'is_available') @Default(true) bool isAvailable,
    @Default(false) bool featured,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Propertiesmodel;

  factory Propertiesmodel.fromJson(Map<String,dynamic>json) => _$PropertiesmodelFromJson(json);
}