// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_gallery_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceGalleryState {

/// Gallery asset IDs of the place's photos, oldest first.
 List<String> get photoIds;/// The photo this place shows on the map.
 String get pinPhotoId;/// Whether [pinPhotoId] was chosen by the user (not picked
/// automatically).
 bool get pinChosen;/// Grid thumbnails loaded so far, by photo ID.
 Map<String, Uint8List> get thumbnails;/// A one-off message, e.g. after the pin photo changed.
 AppNotice? get notice;
/// Create a copy of PlaceGalleryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceGalleryStateCopyWith<PlaceGalleryState> get copyWith => _$PlaceGalleryStateCopyWithImpl<PlaceGalleryState>(this as PlaceGalleryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlaceGalleryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceGalleryState&&const DeepCollectionEquality().equals(other.photoIds, _this.photoIds)&&(identical(other.pinPhotoId, _this.pinPhotoId) || other.pinPhotoId == _this.pinPhotoId)&&(identical(other.pinChosen, _this.pinChosen) || other.pinChosen == _this.pinChosen)&&const DeepCollectionEquality().equals(other.thumbnails, _this.thumbnails)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as PlaceGalleryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.photoIds),_this.pinPhotoId,_this.pinChosen,const DeepCollectionEquality().hash(_this.thumbnails),_this.notice);
}

@override
String toString() {
  final _this = this as PlaceGalleryState;
  return 'PlaceGalleryState(photoIds: ${_this.photoIds}, pinPhotoId: ${_this.pinPhotoId}, pinChosen: ${_this.pinChosen}, thumbnails: ${_this.thumbnails}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $PlaceGalleryStateCopyWith<$Res>  {
  factory $PlaceGalleryStateCopyWith(PlaceGalleryState value, $Res Function(PlaceGalleryState) _then) = _$PlaceGalleryStateCopyWithImpl;
@useResult
$Res call({
 List<String> photoIds, String pinPhotoId, bool pinChosen, Map<String, Uint8List> thumbnails, AppNotice? notice
});




}
/// @nodoc
class _$PlaceGalleryStateCopyWithImpl<$Res>
    implements $PlaceGalleryStateCopyWith<$Res> {
  _$PlaceGalleryStateCopyWithImpl(this._self, this._then);

  final PlaceGalleryState _self;
  final $Res Function(PlaceGalleryState) _then;

/// Create a copy of PlaceGalleryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photoIds = null,Object? pinPhotoId = null,Object? pinChosen = null,Object? thumbnails = null,Object? notice = freezed,}) {
  return _then(PlaceGalleryState.showing(
photoIds: null == photoIds ? _self.photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>,pinPhotoId: null == pinPhotoId ? _self.pinPhotoId : pinPhotoId // ignore: cast_nullable_to_non_nullable
as String,pinChosen: null == pinChosen ? _self.pinChosen : pinChosen // ignore: cast_nullable_to_non_nullable
as bool,thumbnails: null == thumbnails ? _self.thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppNotice?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceGalleryState].
extension PlaceGalleryStatePatterns on PlaceGalleryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlaceGalleryShowing value)?  showing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlaceGalleryShowing() when showing != null:
return showing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlaceGalleryShowing value)  showing,}){
final _that = this;
switch (_that) {
case PlaceGalleryShowing():
return showing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlaceGalleryShowing value)?  showing,}){
final _that = this;
switch (_that) {
case PlaceGalleryShowing() when showing != null:
return showing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> photoIds,  String pinPhotoId,  bool pinChosen,  Map<String, Uint8List> thumbnails,  AppNotice? notice)?  showing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlaceGalleryShowing() when showing != null:
return showing(_that.photoIds,_that.pinPhotoId,_that.pinChosen,_that.thumbnails,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> photoIds,  String pinPhotoId,  bool pinChosen,  Map<String, Uint8List> thumbnails,  AppNotice? notice)  showing,}) {final _that = this;
switch (_that) {
case PlaceGalleryShowing():
return showing(_that.photoIds,_that.pinPhotoId,_that.pinChosen,_that.thumbnails,_that.notice);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> photoIds,  String pinPhotoId,  bool pinChosen,  Map<String, Uint8List> thumbnails,  AppNotice? notice)?  showing,}) {final _that = this;
switch (_that) {
case PlaceGalleryShowing() when showing != null:
return showing(_that.photoIds,_that.pinPhotoId,_that.pinChosen,_that.thumbnails,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class PlaceGalleryShowing implements PlaceGalleryState {
  const PlaceGalleryShowing({required  List<String> photoIds, required this.pinPhotoId, this.pinChosen = false,  Map<String, Uint8List> thumbnails = const {}, this.notice}): _photoIds = photoIds,_thumbnails = thumbnails;
  

/// Gallery asset IDs of the place's photos, oldest first.
 final  List<String> _photoIds;
/// Gallery asset IDs of the place's photos, oldest first.
@override List<String> get photoIds {
  if (_photoIds is EqualUnmodifiableListView) return _photoIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoIds);
}

/// The photo this place shows on the map.
@override final  String pinPhotoId;
/// Whether [pinPhotoId] was chosen by the user (not picked
/// automatically).
@override@JsonKey() final  bool pinChosen;
/// Grid thumbnails loaded so far, by photo ID.
 final  Map<String, Uint8List> _thumbnails;
/// Grid thumbnails loaded so far, by photo ID.
@override@JsonKey() Map<String, Uint8List> get thumbnails {
  if (_thumbnails is EqualUnmodifiableMapView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thumbnails);
}

/// A one-off message, e.g. after the pin photo changed.
@override final  AppNotice? notice;

/// Create a copy of PlaceGalleryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceGalleryShowingCopyWith<PlaceGalleryShowing> get copyWith => _$PlaceGalleryShowingCopyWithImpl<PlaceGalleryShowing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceGalleryShowing&&const DeepCollectionEquality().equals(other.photoIds, _photoIds)&&(identical(other.pinPhotoId, pinPhotoId) || other.pinPhotoId == pinPhotoId)&&(identical(other.pinChosen, pinChosen) || other.pinChosen == pinChosen)&&const DeepCollectionEquality().equals(other.thumbnails, _thumbnails)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_photoIds),pinPhotoId,pinChosen,const DeepCollectionEquality().hash(_thumbnails),notice);
}

@override
String toString() {
    return 'PlaceGalleryState.showing(photoIds: $photoIds, pinPhotoId: $pinPhotoId, pinChosen: $pinChosen, thumbnails: $thumbnails, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $PlaceGalleryShowingCopyWith<$Res> implements $PlaceGalleryStateCopyWith<$Res> {
  factory $PlaceGalleryShowingCopyWith(PlaceGalleryShowing value, $Res Function(PlaceGalleryShowing) _then) = _$PlaceGalleryShowingCopyWithImpl;
@override @useResult
$Res call({
 List<String> photoIds, String pinPhotoId, bool pinChosen, Map<String, Uint8List> thumbnails, AppNotice? notice
});




}
/// @nodoc
class _$PlaceGalleryShowingCopyWithImpl<$Res>
    implements $PlaceGalleryShowingCopyWith<$Res> {
  _$PlaceGalleryShowingCopyWithImpl(this._self, this._then);

  final PlaceGalleryShowing _self;
  final $Res Function(PlaceGalleryShowing) _then;

/// Create a copy of PlaceGalleryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photoIds = null,Object? pinPhotoId = null,Object? pinChosen = null,Object? thumbnails = null,Object? notice = freezed,}) {
  return _then(PlaceGalleryShowing(
photoIds: null == photoIds ? _self._photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>,pinPhotoId: null == pinPhotoId ? _self.pinPhotoId : pinPhotoId // ignore: cast_nullable_to_non_nullable
as String,pinChosen: null == pinChosen ? _self.pinChosen : pinChosen // ignore: cast_nullable_to_non_nullable
as bool,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppNotice?,
  ));
}


}

// dart format on
