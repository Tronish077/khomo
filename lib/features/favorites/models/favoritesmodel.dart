import 'package:freezed_annotation/freezed_annotation.dart';

part 'favoritesmodel.freezed.dart';
part 'favoritesmodel.g.dart';

@freezed
abstract class Favoritesmodel with _$Favoritesmodel{
  const factory Favoritesmodel({
    required String id,
    required String consumer_id,
    required String property_id,
    required DateTime created_at
  }) = _Favoritesmodel;

  factory Favoritesmodel.fromJson(Map<String,dynamic>json) => _$FavoritesmodelFromJson(json);
}