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

 List<String> get imageUrls; String get id; String get providerId; String get title; String get description; PropertyType get type; double get price; String get city; String get area; String get address; int? get bedrooms; int? get roomCapacity; int? get rooms; bool? get selfContained; bool? get meals; bool? get wifi; LandSizeUnit? get unit; double? get size; int? get bathrooms; bool get isAvailable; DateTime get createdAt;
/// Create a copy of Propertiesmodel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertiesmodelCopyWith<Propertiesmodel> get copyWith => _$PropertiesmodelCopyWithImpl<Propertiesmodel>(this as Propertiesmodel, _$identity);

  /// Serializes this Propertiesmodel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Propertiesmodel&&const DeepCollectionEquality().equals(other.imageUrls, imageUrls)&&(identical(other.id, id) || other.id == id)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.address, address) || other.address == address)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.roomCapacity, roomCapacity) || other.roomCapacity == roomCapacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.selfContained, selfContained) || other.selfContained == selfContained)&&(identical(other.meals, meals) || other.meals == meals)&&(identical(other.wifi, wifi) || other.wifi == wifi)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(imageUrls),id,providerId,title,description,type,price,city,area,address,bedrooms,roomCapacity,rooms,selfContained,meals,wifi,unit,size,bathrooms,isAvailable,createdAt]);

@override
String toString() {
  return 'Propertiesmodel(imageUrls: $imageUrls, id: $id, providerId: $providerId, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, address: $address, bedrooms: $bedrooms, roomCapacity: $roomCapacity, rooms: $rooms, selfContained: $selfContained, meals: $meals, wifi: $wifi, unit: $unit, size: $size, bathrooms: $bathrooms, isAvailable: $isAvailable, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PropertiesmodelCopyWith<$Res>  {
  factory $PropertiesmodelCopyWith(Propertiesmodel value, $Res Function(Propertiesmodel) _then) = _$PropertiesmodelCopyWithImpl;
@useResult
$Res call({
 List<String> imageUrls, String id, String providerId, String title, String description, PropertyType type, double price, String city, String area, String address, int? bedrooms, int? roomCapacity, int? rooms, bool? selfContained, bool? meals, bool? wifi, LandSizeUnit? unit, double? size, int? bathrooms, bool isAvailable, DateTime createdAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrls = null,Object? id = null,Object? providerId = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? address = null,Object? bedrooms = freezed,Object? roomCapacity = freezed,Object? rooms = freezed,Object? selfContained = freezed,Object? meals = freezed,Object? wifi = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? isAvailable = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
imageUrls: null == imageUrls ? _self.imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,providerId: null == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,roomCapacity: freezed == roomCapacity ? _self.roomCapacity : roomCapacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,selfContained: freezed == selfContained ? _self.selfContained : selfContained // ignore: cast_nullable_to_non_nullable
as bool?,meals: freezed == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as bool?,wifi: freezed == wifi ? _self.wifi : wifi // ignore: cast_nullable_to_non_nullable
as bool?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> imageUrls,  String id,  String providerId,  String title,  String description,  PropertyType type,  double price,  String city,  String area,  String address,  int? bedrooms,  int? roomCapacity,  int? rooms,  bool? selfContained,  bool? meals,  bool? wifi,  LandSizeUnit? unit,  double? size,  int? bathrooms,  bool isAvailable,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.imageUrls,_that.id,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.address,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.selfContained,_that.meals,_that.wifi,_that.unit,_that.size,_that.bathrooms,_that.isAvailable,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> imageUrls,  String id,  String providerId,  String title,  String description,  PropertyType type,  double price,  String city,  String area,  String address,  int? bedrooms,  int? roomCapacity,  int? rooms,  bool? selfContained,  bool? meals,  bool? wifi,  LandSizeUnit? unit,  double? size,  int? bathrooms,  bool isAvailable,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel():
return $default(_that.imageUrls,_that.id,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.address,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.selfContained,_that.meals,_that.wifi,_that.unit,_that.size,_that.bathrooms,_that.isAvailable,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> imageUrls,  String id,  String providerId,  String title,  String description,  PropertyType type,  double price,  String city,  String area,  String address,  int? bedrooms,  int? roomCapacity,  int? rooms,  bool? selfContained,  bool? meals,  bool? wifi,  LandSizeUnit? unit,  double? size,  int? bathrooms,  bool isAvailable,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Propertiesmodel() when $default != null:
return $default(_that.imageUrls,_that.id,_that.providerId,_that.title,_that.description,_that.type,_that.price,_that.city,_that.area,_that.address,_that.bedrooms,_that.roomCapacity,_that.rooms,_that.selfContained,_that.meals,_that.wifi,_that.unit,_that.size,_that.bathrooms,_that.isAvailable,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Propertiesmodel implements Propertiesmodel {
  const _Propertiesmodel({required final  List<String> imageUrls, required this.id, required this.providerId, required this.title, required this.description, required this.type, required this.price, required this.city, required this.area, required this.address, this.bedrooms, this.roomCapacity, this.rooms, this.selfContained, this.meals, this.wifi, this.unit, this.size, this.bathrooms, required this.isAvailable, required this.createdAt}): _imageUrls = imageUrls;
  factory _Propertiesmodel.fromJson(Map<String, dynamic> json) => _$PropertiesmodelFromJson(json);

 final  List<String> _imageUrls;
@override List<String> get imageUrls {
  if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imageUrls);
}

@override final  String id;
@override final  String providerId;
@override final  String title;
@override final  String description;
@override final  PropertyType type;
@override final  double price;
@override final  String city;
@override final  String area;
@override final  String address;
@override final  int? bedrooms;
@override final  int? roomCapacity;
@override final  int? rooms;
@override final  bool? selfContained;
@override final  bool? meals;
@override final  bool? wifi;
@override final  LandSizeUnit? unit;
@override final  double? size;
@override final  int? bathrooms;
@override final  bool isAvailable;
@override final  DateTime createdAt;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Propertiesmodel&&const DeepCollectionEquality().equals(other._imageUrls, _imageUrls)&&(identical(other.id, id) || other.id == id)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price)&&(identical(other.city, city) || other.city == city)&&(identical(other.area, area) || other.area == area)&&(identical(other.address, address) || other.address == address)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.roomCapacity, roomCapacity) || other.roomCapacity == roomCapacity)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.selfContained, selfContained) || other.selfContained == selfContained)&&(identical(other.meals, meals) || other.meals == meals)&&(identical(other.wifi, wifi) || other.wifi == wifi)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.size, size) || other.size == size)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_imageUrls),id,providerId,title,description,type,price,city,area,address,bedrooms,roomCapacity,rooms,selfContained,meals,wifi,unit,size,bathrooms,isAvailable,createdAt]);

@override
String toString() {
  return 'Propertiesmodel(imageUrls: $imageUrls, id: $id, providerId: $providerId, title: $title, description: $description, type: $type, price: $price, city: $city, area: $area, address: $address, bedrooms: $bedrooms, roomCapacity: $roomCapacity, rooms: $rooms, selfContained: $selfContained, meals: $meals, wifi: $wifi, unit: $unit, size: $size, bathrooms: $bathrooms, isAvailable: $isAvailable, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PropertiesmodelCopyWith<$Res> implements $PropertiesmodelCopyWith<$Res> {
  factory _$PropertiesmodelCopyWith(_Propertiesmodel value, $Res Function(_Propertiesmodel) _then) = __$PropertiesmodelCopyWithImpl;
@override @useResult
$Res call({
 List<String> imageUrls, String id, String providerId, String title, String description, PropertyType type, double price, String city, String area, String address, int? bedrooms, int? roomCapacity, int? rooms, bool? selfContained, bool? meals, bool? wifi, LandSizeUnit? unit, double? size, int? bathrooms, bool isAvailable, DateTime createdAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrls = null,Object? id = null,Object? providerId = null,Object? title = null,Object? description = null,Object? type = null,Object? price = null,Object? city = null,Object? area = null,Object? address = null,Object? bedrooms = freezed,Object? roomCapacity = freezed,Object? rooms = freezed,Object? selfContained = freezed,Object? meals = freezed,Object? wifi = freezed,Object? unit = freezed,Object? size = freezed,Object? bathrooms = freezed,Object? isAvailable = null,Object? createdAt = null,}) {
  return _then(_Propertiesmodel(
imageUrls: null == imageUrls ? _self._imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,providerId: null == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,roomCapacity: freezed == roomCapacity ? _self.roomCapacity : roomCapacity // ignore: cast_nullable_to_non_nullable
as int?,rooms: freezed == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int?,selfContained: freezed == selfContained ? _self.selfContained : selfContained // ignore: cast_nullable_to_non_nullable
as bool?,meals: freezed == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as bool?,wifi: freezed == wifi ? _self.wifi : wifi // ignore: cast_nullable_to_non_nullable
as bool?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as LandSizeUnit?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double?,bathrooms: freezed == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
