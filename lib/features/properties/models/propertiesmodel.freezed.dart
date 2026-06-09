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

 List<String> get image_urls; String get id; ListingType get listing_type; String get provider_id; String get title; String get description; PropertyType get type; int get price; String get city; String get area; int? get bedrooms; int? get room_capacity; int? get rooms; LandType? get land_type; LandSizeUnit? get unit; double? get size; int? get bathrooms; List<String> get amenities; bool? get is_available; bool? get featured; DateTime? get created_at;
/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertiesmodelCopyWith<Propertiesmodel> get copyWith => _$PropertiesmodelCopyWithImpl<Propertiesmodel>(this as Propertiesmodel, _$identity);

  /// Serializes this Propertiesmodel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Propertiesmodel&&const DeepCollectionEquality().equals(other.image_urls, image_urls)&&(identical(other.id, id) || other.id == id)&&(identical(other.listing_type, listing_type) || other.listing_type == listing_type)&&(identical(other.provider_id, provider_id) || other.provider_id == provider_id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.room_capacity, room_capacity) || other.room_capacity == room_capacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.land_type, land_type) || other.land_type == land_type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&const DeepCollectionEquality().equals(other.amenities, amenities)&&(identical(other.is_available, is_available) || other.is_available == is_available)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(image_urls),id,listing_type,provider_id,title,description,type,price,city,area,bedrooms,room_capacity,rooms,land_type,unit,size,bathrooms,const DeepCollectionEquality().hash(amenities),is_available,featured,created_at]);

@override
String toString() {
  return 'Propertiesmodel(image_urls: $image_urls, id: $id, listing_type: $listing_type, provider_id: $provider_id, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, bedrooms: $bedrooms, room_capacity: $room_capacity, rooms: $rooms, land_type: $land_type, unit: $unit, size: $size, bathrooms: $bathrooms, amenities: $amenities, is_available: $is_available, featured: $featured, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $PropertiesmodelCopyWith<$Res>  {
  factory $PropertiesmodelCopyWith(Propertiesmodel value, $Res Function(Propertiesmodel) _then) = _$PropertiesmodelCopyWithImpl;
@useResult
$Res call({
 List<String> image_urls, String id, ListingType listing_type, String provider_id, String title, String description, PropertyType type, int price, String city, String area, int? bedrooms, int? room_capacity, int? rooms, LandType? land_type, LandSizeUnit? unit, double? size, int? bathrooms, List<String> amenities, bool? is_available, bool? featured, DateTime? created_at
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
@pragma('vm:prefer-inline') @override $Res call({Object? image_urls = null,Object? id = null,Object? listing_type = null,Object? provider_id = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? bedrooms = freezed,Object? room_capacity = freezed,Object? rooms = freezed,Object? land_type = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? amenities = null,Object? is_available = freezed,Object? featured = freezed,Object? created_at = freezed,}) {
  return _then(_self.copyWith(
image_urls: null == image_urls ? _self.image_urls : image_urls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listing_type: null == listing_type ? _self.listing_type : listing_type // ignore: cast_nullable_to_non_nullable
as ListingType,provider_id: null == provider_id ? _self.provider_id : provider_id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,room_capacity: freezed == room_capacity ? _self.room_capacity : room_capacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,land_type: freezed == land_type ? _self.land_type : land_type // ignore: cast_nullable_to_non_nullable
as LandType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,is_available: freezed == is_available ? _self.is_available : is_available // ignore: cast_nullable_to_non_nullable
as bool?,featured: freezed == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool?,created_at: freezed == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> image_urls,  String id,  ListingType listing_type,  String provider_id,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms,  int? room_capacity,  int? rooms,  LandType? land_type,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities,  bool? is_available,  bool? featured,  DateTime? created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.image_urls,_that.id,_that.listing_type,_that.provider_id,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.room_capacity,_that.rooms,_that.land_type,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.is_available,_that.featured,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> image_urls,  String id,  ListingType listing_type,  String provider_id,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms,  int? room_capacity,  int? rooms,  LandType? land_type,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities,  bool? is_available,  bool? featured,  DateTime? created_at)  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel():
return $default(_that.image_urls,_that.id,_that.listing_type,_that.provider_id,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.room_capacity,_that.rooms,_that.land_type,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.is_available,_that.featured,_that.created_at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> image_urls,  String id,  ListingType listing_type,  String provider_id,  String title,  String description,  PropertyType type,  int price,  String city,  String area,  int? bedrooms,  int? room_capacity,  int? rooms,  LandType? land_type,  LandSizeUnit? unit,  double? size,  int? bathrooms,  List<String> amenities,  bool? is_available,  bool? featured,  DateTime? created_at)?  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.image_urls,_that.id,_that.listing_type,_that.provider_id,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.bedrooms,_that.room_capacity,_that.rooms,_that.land_type,_that.unit,_that.size,_that.bathrooms,_that.amenities,_that.is_available,_that.featured,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Propertiesmodel implements Propertiesmodel {
  const _Propertiesmodel({required final  List<String> image_urls, required this.id, required this.listing_type, required this.provider_id, required this.title, required this.description, required this.type, required this.price, required this.city, required this.area, this.bedrooms, this.room_capacity, this.rooms, this.land_type, this.unit, this.size, this.bathrooms, required final  List<String> amenities, this.is_available, this.featured, this.created_at}): _image_urls = image_urls,_amenities = amenities;
  factory _Propertiesmodel.fromJson(Map<String, dynamic> json) => _$PropertiesmodelFromJson(json);

 final  List<String> _image_urls;
@override List<String> get image_urls {
  if (_image_urls is EqualUnmodifiableListView) return _image_urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_image_urls);
}

@override final  String id;
@override final  ListingType listing_type;
@override final  String provider_id;
@override final  String title;
@override final  String description;
@override final  PropertyType type;
@override final  int price;
@override final  String city;
@override final  String area;
@override final  int? bedrooms;
@override final  int? room_capacity;
@override final  int? rooms;
@override final  LandType? land_type;
@override final  LandSizeUnit? unit;
@override final  double? size;
@override final  int? bathrooms;
 final  List<String> _amenities;
@override List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

@override final  bool? is_available;
@override final  bool? featured;
@override final  DateTime? created_at;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Propertiesmodel&&const DeepCollectionEquality().equals(other._image_urls, _image_urls)&&(identical(other.id, id) || other.id == id)&&(identical(other.listing_type, listing_type) || other.listing_type == listing_type)&&(identical(other.provider_id, provider_id) || other.provider_id == provider_id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.room_capacity, room_capacity) || other.room_capacity == room_capacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.land_type, land_type) || other.land_type == land_type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&const DeepCollectionEquality().equals(other._amenities, _amenities)&&(identical(other.is_available, is_available) || other.is_available == is_available)&&(identical(other.featured, featured) || other.featured == featured)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_image_urls),id,listing_type,provider_id,title,description,type,price,city,area,bedrooms,room_capacity,rooms,land_type,unit,size,bathrooms,const DeepCollectionEquality().hash(_amenities),is_available,featured,created_at]);

@override
String toString() {
  return 'Propertiesmodel(image_urls: $image_urls, id: $id, listing_type: $listing_type, provider_id: $provider_id, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, bedrooms: $bedrooms, room_capacity: $room_capacity, rooms: $rooms, land_type: $land_type, unit: $unit, size: $size, bathrooms: $bathrooms, amenities: $amenities, is_available: $is_available, featured: $featured, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$PropertiesmodelCopyWith<$Res> implements $PropertiesmodelCopyWith<$Res> {
  factory _$PropertiesmodelCopyWith(_Propertiesmodel value, $Res Function(_Propertiesmodel) _then) = __$PropertiesmodelCopyWithImpl;
@override @useResult
$Res call({
 List<String> image_urls, String id, ListingType listing_type, String provider_id, String title, String description, PropertyType type, int price, String city, String area, int? bedrooms, int? room_capacity, int? rooms, LandType? land_type, LandSizeUnit? unit, double? size, int? bathrooms, List<String> amenities, bool? is_available, bool? featured, DateTime? created_at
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
@override @pragma('vm:prefer-inline') $Res call({Object? image_urls = null,Object? id = null,Object? listing_type = null,Object? provider_id = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? bedrooms = freezed,Object? room_capacity = freezed,Object? rooms = freezed,Object? land_type = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? amenities = null,Object? is_available = freezed,Object? featured = freezed,Object? created_at = freezed,}) {
  return _then(_Propertiesmodel(
image_urls: null == image_urls ? _self._image_urls : image_urls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listing_type: null == listing_type ? _self.listing_type : listing_type // ignore: cast_nullable_to_non_nullable
as ListingType,provider_id: null == provider_id ? _self.provider_id : provider_id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,room_capacity: freezed == room_capacity ? _self.room_capacity : room_capacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,land_type: freezed == land_type ? _self.land_type : land_type // ignore: cast_nullable_to_non_nullable
as LandType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,is_available: freezed == is_available ? _self.is_available : is_available // ignore: cast_nullable_to_non_nullable
as bool?,featured: freezed == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool?,created_at: freezed == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
