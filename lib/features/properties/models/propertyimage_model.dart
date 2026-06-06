import 'package:freezed_annotation/freezed_annotation.dart';

part 'propertyimage_model.freezed.dart';
part 'propertyimage_model.g.dart';

@freezed
abstract class Propertyimage with _$Propertyimage{
  const factory Propertyimage({
    required String id,
    required String property_id,
    required String image_url,
    required int sort_order,
    required DateTime created_at
  }) = _Propertyimage;

  factory Propertyimage.fromJson(Map<String,dynamic> json) => _$PropertyimageFromJson(json);
}