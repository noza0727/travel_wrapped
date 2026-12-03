// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_photo_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibraryPhotoModel {

 String get id; int get takenAtMs; double? get latitude; double? get longitude;
/// Create a copy of LibraryPhotoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryPhotoModelCopyWith<LibraryPhotoModel> get copyWith => _$LibraryPhotoModelCopyWithImpl<LibraryPhotoModel>(this as LibraryPhotoModel, _$identity);

  /// Serializes this LibraryPhotoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryPhotoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryPhotoModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.takenAtMs, _this.takenAtMs) || other.takenAtMs == _this.takenAtMs)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryPhotoModel;
  return Object.hash(runtimeType,_this.id,_this.takenAtMs,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as LibraryPhotoModel;
  return 'LibraryPhotoModel(id: ${_this.id}, takenAtMs: ${_this.takenAtMs}, latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $LibraryPhotoModelCopyWith<$Res>  {
  factory $LibraryPhotoModelCopyWith(LibraryPhotoModel value, $Res Function(LibraryPhotoModel) _then) = _$LibraryPhotoModelCopyWithImpl;
@useResult
$Res call({
 String id, int takenAtMs, double? latitude, double? longitude
});




}
/// @nodoc
class _$LibraryPhotoModelCopyWithImpl<$Res>
    implements $LibraryPhotoModelCopyWith<$Res> {
  _$LibraryPhotoModelCopyWithImpl(this._self, this._then);

  final LibraryPhotoModel _self;
  final $Res Function(LibraryPhotoModel) _then;

/// Create a copy of LibraryPhotoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? takenAtMs = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(LibraryPhotoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,takenAtMs: null == takenAtMs ? _self.takenAtMs : takenAtMs // ignore: cast_nullable_to_non_nullable
as int,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryPhotoModel].
extension LibraryPhotoModelPatterns on LibraryPhotoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryPhotoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryPhotoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryPhotoModel value)  $default,){
final _that = this;
switch (_that) {
case _LibraryPhotoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryPhotoModel value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryPhotoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int takenAtMs,  double? latitude,  double? longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryPhotoModel() when $default != null:
return $default(_that.id,_that.takenAtMs,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int takenAtMs,  double? latitude,  double? longitude)  $default,) {final _that = this;
switch (_that) {
case _LibraryPhotoModel():
return $default(_that.id,_that.takenAtMs,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int takenAtMs,  double? latitude,  double? longitude)?  $default,) {final _that = this;
switch (_that) {
case _LibraryPhotoModel() when $default != null:
return $default(_that.id,_that.takenAtMs,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryPhotoModel implements LibraryPhotoModel {
  const _LibraryPhotoModel({required this.id, required this.takenAtMs, this.latitude, this.longitude});
  factory _LibraryPhotoModel.fromJson(Map<String, dynamic> json) => _$LibraryPhotoModelFromJson(json);

@override final  String id;
@override final  int takenAtMs;
@override final  double? latitude;
@override final  double? longitude;

/// Create a copy of LibraryPhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryPhotoModelCopyWith<_LibraryPhotoModel> get copyWith => __$LibraryPhotoModelCopyWithImpl<_LibraryPhotoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryPhotoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryPhotoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.takenAtMs, takenAtMs) || other.takenAtMs == takenAtMs)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,takenAtMs,latitude,longitude);
}

@override
String toString() {
    return 'LibraryPhotoModel(id: $id, takenAtMs: $takenAtMs, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$LibraryPhotoModelCopyWith<$Res> implements $LibraryPhotoModelCopyWith<$Res> {
  factory _$LibraryPhotoModelCopyWith(_LibraryPhotoModel value, $Res Function(_LibraryPhotoModel) _then) = __$LibraryPhotoModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int takenAtMs, double? latitude, double? longitude
});




}
/// @nodoc
class __$LibraryPhotoModelCopyWithImpl<$Res>
    implements _$LibraryPhotoModelCopyWith<$Res> {
  __$LibraryPhotoModelCopyWithImpl(this._self, this._then);

  final _LibraryPhotoModel _self;
  final $Res Function(_LibraryPhotoModel) _then;

/// Create a copy of LibraryPhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? takenAtMs = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_LibraryPhotoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,takenAtMs: null == takenAtMs ? _self.takenAtMs : takenAtMs // ignore: cast_nullable_to_non_nullable
as int,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
