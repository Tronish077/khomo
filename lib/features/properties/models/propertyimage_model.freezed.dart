// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'propertyimage_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Propertyimage {

 String get id; String get property_id; String get image_url; int get sort_order; DateTime get created_at;
/// Create a copy of Propertyimage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyimageCopyWith<Propertyimage> get copyWith => _$PropertyimageCopyWithImpl<Propertyimage>(this as Propertyimage, _$identity);

  /// Serializes this Propertyimage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Propertyimage&&(identical(other.id, id) || other.id == id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.image_url, image_url) || other.image_url == image_url)&&(identical(other.sort_order, sort_order) || other.sort_order == sort_order)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,property_id,image_url,sort_order,created_at);

@override
String toString() {
  return 'Propertyimage(id: $id, property_id: $property_id, image_url: $image_url, sort_order: $sort_order, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $PropertyimageCopyWith<$Res>  {
  factory $PropertyimageCopyWith(Propertyimage value, $Res Function(Propertyimage) _then) = _$PropertyimageCopyWithImpl;
@useResult
$Res call({
 String id, String property_id, String image_url, int sort_order, DateTime created_at
});




}
/// @nodoc
class _$PropertyimageCopyWithImpl<$Res>
    implements $PropertyimageCopyWith<$Res> {
  _$PropertyimageCopyWithImpl(this._self, this._then);

  final Propertyimage _self;
  final $Res Function(Propertyimage) _then;

/// Create a copy of Propertyimage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? property_id = null,Object? image_url = null,Object? sort_order = null,Object? created_at = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,image_url: null == image_url ? _self.image_url : image_url // ignore: cast_nullable_to_non_nullable
as String,sort_order: null == sort_order ? _self.sort_order : sort_order // ignore: cast_nullable_to_non_nullable
as int,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Propertyimage].
extension PropertyimagePatterns on Propertyimage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Propertyimage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Propertyimage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Propertyimage value)  $default,){
final _that = this;
switch (_that) {
case _Propertyimage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Propertyimage value)?  $default,){
final _that = this;
switch (_that) {
case _Propertyimage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String property_id,  String image_url,  int sort_order,  DateTime created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Propertyimage() when $default != null:
return $default(_that.id,_that.property_id,_that.image_url,_that.sort_order,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String property_id,  String image_url,  int sort_order,  DateTime created_at)  $default,) {final _that = this;
switch (_that) {
case _Propertyimage():
return $default(_that.id,_that.property_id,_that.image_url,_that.sort_order,_that.created_at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String property_id,  String image_url,  int sort_order,  DateTime created_at)?  $default,) {final _that = this;
switch (_that) {
case _Propertyimage() when $default != null:
return $default(_that.id,_that.property_id,_that.image_url,_that.sort_order,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Propertyimage implements Propertyimage {
  const _Propertyimage({required this.id, required this.property_id, required this.image_url, required this.sort_order, required this.created_at});
  factory _Propertyimage.fromJson(Map<String, dynamic> json) => _$PropertyimageFromJson(json);

@override final  String id;
@override final  String property_id;
@override final  String image_url;
@override final  int sort_order;
@override final  DateTime created_at;

/// Create a copy of Propertyimage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyimageCopyWith<_Propertyimage> get copyWith => __$PropertyimageCopyWithImpl<_Propertyimage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyimageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Propertyimage&&(identical(other.id, id) || other.id == id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.image_url, image_url) || other.image_url == image_url)&&(identical(other.sort_order, sort_order) || other.sort_order == sort_order)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,property_id,image_url,sort_order,created_at);

@override
String toString() {
  return 'Propertyimage(id: $id, property_id: $property_id, image_url: $image_url, sort_order: $sort_order, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$PropertyimageCopyWith<$Res> implements $PropertyimageCopyWith<$Res> {
  factory _$PropertyimageCopyWith(_Propertyimage value, $Res Function(_Propertyimage) _then) = __$PropertyimageCopyWithImpl;
@override @useResult
$Res call({
 String id, String property_id, String image_url, int sort_order, DateTime created_at
});




}
/// @nodoc
class __$PropertyimageCopyWithImpl<$Res>
    implements _$PropertyimageCopyWith<$Res> {
  __$PropertyimageCopyWithImpl(this._self, this._then);

  final _Propertyimage _self;
  final $Res Function(_Propertyimage) _then;

/// Create a copy of Propertyimage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? property_id = null,Object? image_url = null,Object? sort_order = null,Object? created_at = null,}) {
  return _then(_Propertyimage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,image_url: null == image_url ? _self.image_url : image_url // ignore: cast_nullable_to_non_nullable
as String,sort_order: null == sort_order ? _self.sort_order : sort_order // ignore: cast_nullable_to_non_nullable
as int,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
