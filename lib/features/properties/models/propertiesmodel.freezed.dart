// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'propertiesmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Propertiesmodel {

@JsonKey(name: 'image_urls') List<String> get imageUrls; String get id;@JsonKey(name: 'listing_type') ListingType get listingType;@JsonKey(name: 'provider_id') String get providerId; String get title; String get description; PropertyType get type; int get price; String get city; String get area; int? get bedrooms;@JsonKey(name: 'room_capacity') int? get roomCapacity; int? get rooms;@JsonKey(name: 'land_type') LandType? get landType; LandSizeUnit? get unit; double? get size; int? get bathrooms; List<String> get amenities;@JsonKey(name: 'is_available') bool get isAvailable; bool get featured;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertiesmodelCopyWith<Propertiesmodel> get copyWith => _$PropertiesmodelCopyWithImpl<Propertiesmodel>(this as Propertiesmodel, _$identity);

  /// Serializes this Propertiesmodel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Propertiesmodel&&const DeepCollectionEquality().equals(other.imageUrls, imageUrls)&&(identical(other.id, id) || other.id == id)&&(identical(other.listingType, listingType) || other.listingType == listingType)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.roomCapacity, roomCapacity) || other.roomCapacity == roomCapacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.landType, landType) || other.landType == landType)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&const DeepCollectionEquality().equals(other.amenities, amenities)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(imageUrls),id,listingType,providerId,title,description,type,price,city,area,bedrooms,roomCapacity,rooms,landType,unit,size,bathrooms,const DeepCollectionEquality().hash(amenities),isAvailable,featured,createdAt]);

@override
String toString() {
  return 'Propertiesmodel(imageUrls: $imageUrls, id: $id, listingType: $listingType, providerId: $providerId, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, bedrooms: $bedrooms, roomCapacity: $roomCapacity, rooms: $rooms, landType: $landType, unit: $unit, size: $size, bathrooms: $bathrooms, amenities: $amenities, isAvailable: $isAvailable, featured: $featured, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PropertiesmodelCopyWith<$Res>  {
  factory $PropertiesmodelCopyWith(Propertiesmodel value, $Res Function(Propertiesmodel) _then) = _$PropertiesmodelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'image_urls') List<String> imageUrls, String id,@JsonKey(name: 'listing_type') ListingType listingType,@JsonKey(name: 'provider_id') String providerId, String title, String description, PropertyType type, int price, String city, String area, int? bedrooms,@JsonKey(name: 'room_capacity') int? roomCapacity, int? rooms,@JsonKey(name: 'land_type') LandType? landType, LandSizeUnit? unit, double? size, int? bathrooms, List<String> amenities,@JsonKey(name: 'is_available') bool isAvailable, bool featured,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$PropertiesmodelCopyWithImpl<$Res>
    implements $PropertiesmodelCopyWith<$Res> {
  _$PropertiesmodelCopyWithImpl(this._self, this._then);

  final Propertiesmodel _self;
  final $Res Function(Propertiesmodel) _then;

/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrls = null,Object? id = null,Object? listingType = null,Object? providerId = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? bedrooms = freezed,Object? roomCapacity = freezed,Object? rooms = freezed,Object? landType = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? amenities = null,Object? isAvailable = null,Object? featured = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
imageUrls: null == imageUrls ? _self.imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingType: null == listingType ? _self.listingType : listingType // ignore: cast_nullable_to_non_nullable
as ListingType,providerId: null == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,roomCapacity: freezed == roomCapacity ? _self.roomCapacity : roomCapacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,landType: freezed == landType ? _self.landType : landType // ignore: cast_nullable_to_non_nullable
as LandType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Propertiesmodel].
extension PropertiesmodelPatterns on Propertiesmodel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Propertiesmodel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Propertiesmodel value)  $default,){
final _that = this;
switch (_that) {
case _Propertiesmodel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Propertiesmodel value)?  $default,){
final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_urls')  List<String> imageUrls,  String id, @JsonKey(name: 'listing_type')  ListingType listingType, @JsonKey(name: 'provider_id')  String providerId,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms, @JsonKey(name: 'room_capacity')  int? roomCapacity,  int? rooms, @JsonKey(name: 'land_type')  LandType? landType,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities, @JsonKey(name: 'is_available')  bool isAvailable,  bool featured, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.imageUrls,_that.id,_that.listingType,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.landType,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.isAvailable,_that.featured,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_urls')  List<String> imageUrls,  String id, @JsonKey(name: 'listing_type')  ListingType listingType, @JsonKey(name: 'provider_id')  String providerId,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms, @JsonKey(name: 'room_capacity')  int? roomCapacity,  int? rooms, @JsonKey(name: 'land_type')  LandType? landType,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities, @JsonKey(name: 'is_available')  bool isAvailable,  bool featured, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel():
return $default(_that.imageUrls,_that.id,_that.listingType,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.landType,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.isAvailable,_that.featured,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'image_urls')  List<String> imageUrls,  String id, @JsonKey(name: 'listing_type')  ListingType listingType, @JsonKey(name: 'provider_id')  String providerId,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms, @JsonKey(name: 'room_capacity')  int? roomCapacity,  int? rooms, @JsonKey(name: 'land_type')  LandType? landType,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities, @JsonKey(name: 'is_available')  bool isAvailable,  bool featured, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.imageUrls,_that.id,_that.listingType,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.landType,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.isAvailable,_that.featured,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Propertiesmodel implements Propertiesmodel {
  const _Propertiesmodel({@JsonKey(name: 'image_urls') required final  List<String> imageUrls, required this.id, @JsonKey(name: 'listing_type') required this.listingType, @JsonKey(name: 'provider_id') required this.providerId, required this.title, required this.description, required this.type, required this.price, required this.city, required this.area, this.bedrooms, @JsonKey(name: 'room_capacity') this.roomCapacity, this.rooms, @JsonKey(name: 'land_type') this.landType, this.unit, this.size, this.bathrooms, final  List<String> amenities = const [], @JsonKey(name: 'is_available') this.isAvailable = true, this.featured = false, @JsonKey(name: 'created_at') this.createdAt}): _imageUrls = imageUrls,_amenities = amenities;
  factory _Propertiesmodel.fromJson(Map<String, dynamic> json) => _$PropertiesmodelFromJson(json);

 final  List<String> _imageUrls;
@override@JsonKey(name: 'image_urls') List<String> get imageUrls {
  if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imageUrls);
}

@override final  String id;
@override@JsonKey(name: 'listing_type') final  ListingType listingType;
@override@JsonKey(name: 'provider_id') final  String providerId;
@override final  String title;
@override final  String description;
@override final  PropertyType type;
@override final  int price;
@override final  String city;
@override final  String area;
@override final  int? bedrooms;
@override@JsonKey(name: 'room_capacity') final  int? roomCapacity;
@override final  int? rooms;
@override@JsonKey(name: 'land_type') final  LandType? landType;
@override final  LandSizeUnit? unit;
@override final  double? size;
@override final  int? bathrooms;
 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

@override@JsonKey(name: 'is_available') final  bool isAvailable;
@override@JsonKey() final  bool featured;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertiesmodelCopyWith<_Propertiesmodel> get copyWith => __$PropertiesmodelCopyWithImpl<_Propertiesmodel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertiesmodelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Propertiesmodel&&const DeepCollectionEquality().equals(other._imageUrls, _imageUrls)&&(identical(other.id, id) || other.id == id)&&(identical(other.listingType, listingType) || other.listingType == listingType)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.roomCapacity, roomCapacity) || other.roomCapacity == roomCapacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.landType, landType) || other.landType == landType)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&const DeepCollectionEquality().equals(other._amenities, _amenities)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_imageUrls),id,listingType,providerId,title,description,type,price,city,area,bedrooms,roomCapacity,rooms,landType,unit,size,bathrooms,const DeepCollectionEquality().hash(_amenities),isAvailable,featured,createdAt]);

@override
String toString() {
  return 'Propertiesmodel(imageUrls: $imageUrls, id: $id, listingType: $listingType, providerId: $providerId, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, bedrooms: $bedrooms, roomCapacity: $roomCapacity, rooms: $rooms, landType: $landType, unit: $unit, size: $size, bathrooms: $bathrooms, amenities: $amenities, isAvailable: $isAvailable, featured: $featured, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PropertiesmodelCopyWith<$Res> implements $PropertiesmodelCopyWith<$Res> {
  factory _$PropertiesmodelCopyWith(_Propertiesmodel value, $Res Function(_Propertiesmodel) _then) = __$PropertiesmodelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'image_urls') List<String> imageUrls, String id,@JsonKey(name: 'listing_type') ListingType listingType,@JsonKey(name: 'provider_id') String providerId, String title, String description, PropertyType type, int price, String city, String area, int? bedrooms,@JsonKey(name: 'room_capacity') int? roomCapacity, int? rooms,@JsonKey(name: 'land_type') LandType? landType, LandSizeUnit? unit, double? size, int? bathrooms, List<String> amenities,@JsonKey(name: 'is_available') bool isAvailable, bool featured,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$PropertiesmodelCopyWithImpl<$Res>
    implements _$PropertiesmodelCopyWith<$Res> {
  __$PropertiesmodelCopyWithImpl(this._self, this._then);

  final _Propertiesmodel _self;
  final $Res Function(_Propertiesmodel) _then;

/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrls = null,Object? id = null,Object? listingType = null,Object? providerId = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? bedrooms = freezed,Object? roomCapacity = freezed,Object? rooms = freezed,Object? landType = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? amenities = null,Object? isAvailable = null,Object? featured = null,Object? createdAt = freezed,}) {
  return _then(_Propertiesmodel(
imageUrls: null == imageUrls ? _self._imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingType: null == listingType ? _self.listingType : listingType // ignore: cast_nullable_to_non_nullable
as ListingType,providerId: null == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,roomCapacity: freezed == roomCapacity ? _self.roomCapacity : roomCapacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,landType: freezed == landType ? _self.landType : landType // ignore: cast_nullable_to_non_nullable
as LandType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
