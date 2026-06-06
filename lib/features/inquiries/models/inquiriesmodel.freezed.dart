// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inquiriesmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Inquiriesmodel {

 int get id; String get property_id; String get consumer_id; String? get message; DateTime get created_at;
/// Create a copy of Inquiriesmodel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InquiriesmodelCopyWith<Inquiriesmodel> get copyWith => _$InquiriesmodelCopyWithImpl<Inquiriesmodel>(this as Inquiriesmodel, _$identity);

  /// Serializes this Inquiriesmodel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Inquiriesmodel&&(identical(other.id, id) || other.id == id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.consumer_id, consumer_id) || other.consumer_id == consumer_id)&&(identical(other.message, message) || other.message == message)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,property_id,consumer_id,message,created_at);

@override
String toString() {
  return 'Inquiriesmodel(id: $id, property_id: $property_id, consumer_id: $consumer_id, message: $message, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $InquiriesmodelCopyWith<$Res>  {
  factory $InquiriesmodelCopyWith(Inquiriesmodel value, $Res Function(Inquiriesmodel) _then) = _$InquiriesmodelCopyWithImpl;
@useResult
$Res call({
 int id, String property_id, String consumer_id, String? message, DateTime created_at
});




}
/// @nodoc
class _$InquiriesmodelCopyWithImpl<$Res>
    implements $InquiriesmodelCopyWith<$Res> {
  _$InquiriesmodelCopyWithImpl(this._self, this._then);

  final Inquiriesmodel _self;
  final $Res Function(Inquiriesmodel) _then;

/// Create a copy of Inquiriesmodel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? property_id = null,Object? consumer_id = null,Object? message = freezed,Object? created_at = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,consumer_id: null == consumer_id ? _self.consumer_id : consumer_id // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Inquiriesmodel].
extension InquiriesmodelPatterns on Inquiriesmodel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Inquiriesmodel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Inquiriesmodel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Inquiriesmodel value)  $default,){
final _that = this;
switch (_that) {
case _Inquiriesmodel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Inquiriesmodel value)?  $default,){
final _that = this;
switch (_that) {
case _Inquiriesmodel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String property_id,  String consumer_id,  String? message,  DateTime created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Inquiriesmodel() when $default != null:
return $default(_that.id,_that.property_id,_that.consumer_id,_that.message,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String property_id,  String consumer_id,  String? message,  DateTime created_at)  $default,) {final _that = this;
switch (_that) {
case _Inquiriesmodel():
return $default(_that.id,_that.property_id,_that.consumer_id,_that.message,_that.created_at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String property_id,  String consumer_id,  String? message,  DateTime created_at)?  $default,) {final _that = this;
switch (_that) {
case _Inquiriesmodel() when $default != null:
return $default(_that.id,_that.property_id,_that.consumer_id,_that.message,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Inquiriesmodel implements Inquiriesmodel {
  const _Inquiriesmodel({required this.id, required this.property_id, required this.consumer_id, this.message, required this.created_at});
  factory _Inquiriesmodel.fromJson(Map<String, dynamic> json) => _$InquiriesmodelFromJson(json);

@override final  int id;
@override final  String property_id;
@override final  String consumer_id;
@override final  String? message;
@override final  DateTime created_at;

/// Create a copy of Inquiriesmodel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InquiriesmodelCopyWith<_Inquiriesmodel> get copyWith => __$InquiriesmodelCopyWithImpl<_Inquiriesmodel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InquiriesmodelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Inquiriesmodel&&(identical(other.id, id) || other.id == id)&&(identical(other.property_id, property_id) || other.property_id == property_id)&&(identical(other.consumer_id, consumer_id) || other.consumer_id == consumer_id)&&(identical(other.message, message) || other.message == message)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,property_id,consumer_id,message,created_at);

@override
String toString() {
  return 'Inquiriesmodel(id: $id, property_id: $property_id, consumer_id: $consumer_id, message: $message, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$InquiriesmodelCopyWith<$Res> implements $InquiriesmodelCopyWith<$Res> {
  factory _$InquiriesmodelCopyWith(_Inquiriesmodel value, $Res Function(_Inquiriesmodel) _then) = __$InquiriesmodelCopyWithImpl;
@override @useResult
$Res call({
 int id, String property_id, String consumer_id, String? message, DateTime created_at
});




}
/// @nodoc
class __$InquiriesmodelCopyWithImpl<$Res>
    implements _$InquiriesmodelCopyWith<$Res> {
  __$InquiriesmodelCopyWithImpl(this._self, this._then);

  final _Inquiriesmodel _self;
  final $Res Function(_Inquiriesmodel) _then;

/// Create a copy of Inquiriesmodel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? property_id = null,Object? consumer_id = null,Object? message = freezed,Object? created_at = null,}) {
  return _then(_Inquiriesmodel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,property_id: null == property_id ? _self.property_id : property_id // ignore: cast_nullable_to_non_nullable
as String,consumer_id: null == consumer_id ? _self.consumer_id : consumer_id // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
