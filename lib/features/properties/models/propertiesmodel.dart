import 'package:freezed_annotation/freezed_annotation.dart';

part 'propertiesmodel.freezed.dart';
part 'propertiesmodel.g.dart';

enum PropertyType{
  House,Land,Hostel,Quarters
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
    required List<String> image_urls,
    required String id,
    required ListingType listing_type,
    required String provider_id,
    required String title,
    required String description,
    required PropertyType type,
    required int price,
    required String city,
    required String area,
    int? bedrooms,
    int? room_capacity,
    int? rooms,
    LandType? land_type,
    LandSizeUnit? unit,
    double? size,
    int? bathrooms,
    required List<String> amenities,
    bool? is_available,
    bool? featured,
    DateTime? created_at,
  }) = _Propertiesmodel;

  factory Propertiesmodel.fromJson(Map<String,dynamic>json) => _$PropertiesmodelFromJson(json);
}