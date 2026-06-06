import 'package:freezed_annotation/freezed_annotation.dart';

part 'propertiesmodel.freezed.dart';
part 'propertiesmodel.g.dart';

enum PropertyType{
  House,Land,Hostel,Quarters,Apartment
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
    required List<String> imageUrls,
    required String id,
    required String providerId,
    required String title,
    required String description,
    required PropertyType type,
    required double price,
    required String city,
    required String area,
    required String address,
    int? bedrooms,
    int? roomCapacity,
    int? rooms,
    bool? selfContained,
    bool? meals,
    bool? wifi, 
    LandSizeUnit? unit,
    double? size,
    int? bathrooms,
    required bool isAvailable,
    required DateTime createdAt,
  }) = _Propertiesmodel;

  factory Propertiesmodel.fromJson(Map<String,dynamic>json) => _$PropertiesmodelFromJson(json);
}