import 'package:freezed_annotation/freezed_annotation.dart';

part 'favoritesmodel.freezed.dart';
part 'favoritesmodel.g.dart';

@freezed
abstract class Favoritesmodel with _$Favoritesmodel{
  const factory Favoritesmodel({
    required String user_id,
    required String property_id,
  }) = _Favoritesmodel;

  factory Favoritesmodel.fromJson(Map<String,dynamic>json) => _$FavoritesmodelFromJson(json);
}