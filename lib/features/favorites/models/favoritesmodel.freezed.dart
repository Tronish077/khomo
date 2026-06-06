// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favoritesmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Favoritesmodel {

 String get id; String get consumer_id; String get property_id; DateTime get created_at;
/// Create a copy of Favoritesmodel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesmodelCopyWith<Favoritesmodel> get copyWith => _$FavoritesmodelCopyWithImpl<Favoritesmodel>(this as Favoritesmodel, _$identity);

  /// Serializes this Favoritesmodel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Favoritesmodel&&(identical(other.id, id) || other.id == id)&&(identical(other.consumer_id, consumer_id) || other.consumer_id == consumer_id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,consumer_id,property_id,created_at);

@override
String toString() {
  return 'Favoritesmodel(id: $id, consumer_id: $consumer_id, property_id: $property_id, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $FavoritesmodelCopyWith<$Res>  {
  factory $FavoritesmodelCopyWith(Favoritesmodel value, $Res Function(Favoritesmodel) _then) = _$FavoritesmodelCopyWithImpl;
@useResult
$Res call({
 String id, String consumer_id, String property_id, DateTime created_at
});




}
/// @nodoc
class _$FavoritesmodelCopyWithImpl<$Res>
    implements $FavoritesmodelCopyWith<$Res> {
  _$FavoritesmodelCopyWithImpl(this._self, this._then);

  final Favoritesmodel _self;
  final $Res Function(Favoritesmodel) _then;

/// Create a copy of Favoritesmodel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? consumer_id = null,Object? property_id = null,Object? created_at = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,consumer_id: null == consumer_id ? _self.consumer_id : consumer_id // ignore: cast_nullable_to_non_nullable
as String,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Favoritesmodel].
extension FavoritesmodelPatterns on Favoritesmodel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Favoritesmodel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Favoritesmodel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Favoritesmodel value)  $default,){
final _that = this;
switch (_that) {
case _Favoritesmodel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Favoritesmodel value)?  $default,){
final _that = this;
switch (_that) {
case _Favoritesmodel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String consumer_id,  String property_id,  DateTime created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Favoritesmodel() when $default != null:
return $default(_that.id,_that.consumer_id,_that.property_id,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String consumer_id,  String property_id,  DateTime created_at)  $default,) {final _that = this;
switch (_that) {
case _Favoritesmodel():
return $default(_that.id,_that.consumer_id,_that.property_id,_that.created_at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String consumer_id,  String property_id,  DateTime created_at)?  $default,) {final _that = this;
switch (_that) {
case _Favoritesmodel() when $default != null:
return $default(_that.id,_that.consumer_id,_that.property_id,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Favoritesmodel implements Favoritesmodel {
  const _Favoritesmodel({required this.id, required this.consumer_id, required this.property_id, required this.created_at});
  factory _Favoritesmodel.fromJson(Map<String, dynamic> json) => _$FavoritesmodelFromJson(json);

@override final  String id;
@override final  String consumer_id;
@override final  String property_id;
@override final  DateTime created_at;

/// Create a copy of Favoritesmodel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesmodelCopyWith<_Favoritesmodel> get copyWith => __$FavoritesmodelCopyWithImpl<_Favoritesmodel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoritesmodelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Favoritesmodel&&(identical(other.id, id) || other.id == id)&&(identical(other.consumer_id, consumer_id) || other.consumer_id == consumer_id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,consumer_id,property_id,created_at);

@override
String toString() {
  return 'Favoritesmodel(id: $id, consumer_id: $consumer_id, property_id: $property_id, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$FavoritesmodelCopyWith<$Res> implements $FavoritesmodelCopyWith<$Res> {
  factory _$FavoritesmodelCopyWith(_Favoritesmodel value, $Res Function(_Favoritesmodel) _then) = __$FavoritesmodelCopyWithImpl;
@override @useResult
$Res call({
 String id, String consumer_id, String property_id, DateTime created_at
});




}
/// @nodoc
class __$FavoritesmodelCopyWithImpl<$Res>
    implements _$FavoritesmodelCopyWith<$Res> {
  __$FavoritesmodelCopyWithImpl(this._self, this._then);

  final _Favoritesmodel _self;
  final $Res Function(_Favoritesmodel) _then;

/// Create a copy of Favoritesmodel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? consumer_id = null,Object? property_id = null,Object? created_at = null,}) {
  return _then(_Favoritesmodel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,consumer_id: null == consumer_id ? _self.consumer_id : consumer_id // ignore: cast_nullable_to_non_nullable
as String,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
