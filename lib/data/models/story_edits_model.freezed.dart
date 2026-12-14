// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_edits_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryEditsModel {

 String? get coverPhotoId; List<String>? get photoIds;
/// Create a copy of StoryEditsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryEditsModelCopyWith<StoryEditsModel> get copyWith => _$StoryEditsModelCopyWithImpl<StoryEditsModel>(this as StoryEditsModel, _$identity);

  /// Serializes this StoryEditsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryEditsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryEditsModel&&(identical(other.coverPhotoId, _this.coverPhotoId) || other.coverPhotoId == _this.coverPhotoId)&&const DeepCollectionEquality().equals(other.photoIds, _this.photoIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryEditsModel;
  return Object.hash(runtimeType,_this.coverPhotoId,const DeepCollectionEquality().hash(_this.photoIds));
}

@override
String toString() {
  final _this = this as StoryEditsModel;
  return 'StoryEditsModel(coverPhotoId: ${_this.coverPhotoId}, photoIds: ${_this.photoIds})';
}


}

/// @nodoc
abstract mixin class $StoryEditsModelCopyWith<$Res>  {
  factory $StoryEditsModelCopyWith(StoryEditsModel value, $Res Function(StoryEditsModel) _then) = _$StoryEditsModelCopyWithImpl;
@useResult
$Res call({
 String? coverPhotoId, List<String>? photoIds
});




}
/// @nodoc
class _$StoryEditsModelCopyWithImpl<$Res>
    implements $StoryEditsModelCopyWith<$Res> {
  _$StoryEditsModelCopyWithImpl(this._self, this._then);

  final StoryEditsModel _self;
  final $Res Function(StoryEditsModel) _then;

/// Create a copy of StoryEditsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coverPhotoId = freezed,Object? photoIds = freezed,}) {
  return _then(StoryEditsModel(
coverPhotoId: freezed == coverPhotoId ? _self.coverPhotoId : coverPhotoId // ignore: cast_nullable_to_non_nullable
as String?,photoIds: freezed == photoIds ? _self.photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryEditsModel].
extension StoryEditsModelPatterns on StoryEditsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryEditsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryEditsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryEditsModel value)  $default,){
final _that = this;
switch (_that) {
case _StoryEditsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryEditsModel value)?  $default,){
final _that = this;
switch (_that) {
case _StoryEditsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? coverPhotoId,  List<String>? photoIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryEditsModel() when $default != null:
return $default(_that.coverPhotoId,_that.photoIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? coverPhotoId,  List<String>? photoIds)  $default,) {final _that = this;
switch (_that) {
case _StoryEditsModel():
return $default(_that.coverPhotoId,_that.photoIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? coverPhotoId,  List<String>? photoIds)?  $default,) {final _that = this;
switch (_that) {
case _StoryEditsModel() when $default != null:
return $default(_that.coverPhotoId,_that.photoIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryEditsModel implements StoryEditsModel {
  const _StoryEditsModel({this.coverPhotoId,  List<String>? photoIds}): _photoIds = photoIds;
  factory _StoryEditsModel.fromJson(Map<String, dynamic> json) => _$StoryEditsModelFromJson(json);

@override final  String? coverPhotoId;
 final  List<String>? _photoIds;
@override List<String>? get photoIds {
  final value = _photoIds;
  if (value == null) return null;
  if (_photoIds is EqualUnmodifiableListView) return _photoIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StoryEditsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryEditsModelCopyWith<_StoryEditsModel> get copyWith => __$StoryEditsModelCopyWithImpl<_StoryEditsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryEditsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryEditsModel&&(identical(other.coverPhotoId, coverPhotoId) || other.coverPhotoId == coverPhotoId)&&const DeepCollectionEquality().equals(other.photoIds, _photoIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,coverPhotoId,const DeepCollectionEquality().hash(_photoIds));
}

@override
String toString() {
    return 'StoryEditsModel(coverPhotoId: $coverPhotoId, photoIds: $photoIds)';
}


}

/// @nodoc
abstract mixin class _$StoryEditsModelCopyWith<$Res> implements $StoryEditsModelCopyWith<$Res> {
  factory _$StoryEditsModelCopyWith(_StoryEditsModel value, $Res Function(_StoryEditsModel) _then) = __$StoryEditsModelCopyWithImpl;
@override @useResult
$Res call({
 String? coverPhotoId, List<String>? photoIds
});




}
/// @nodoc
class __$StoryEditsModelCopyWithImpl<$Res>
    implements _$StoryEditsModelCopyWith<$Res> {
  __$StoryEditsModelCopyWithImpl(this._self, this._then);

  final _StoryEditsModel _self;
  final $Res Function(_StoryEditsModel) _then;

/// Create a copy of StoryEditsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coverPhotoId = freezed,Object? photoIds = freezed,}) {
  return _then(_StoryEditsModel(
coverPhotoId: freezed == coverPhotoId ? _self.coverPhotoId : coverPhotoId // ignore: cast_nullable_to_non_nullable
as String?,photoIds: freezed == photoIds ? _self._photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
