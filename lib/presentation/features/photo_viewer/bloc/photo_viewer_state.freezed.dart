// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_viewer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotoViewerState {

/// Gallery asset IDs to swipe through, oldest first.
 List<String> get photoIds;/// The photo on screen.
 int get index;/// The photo the place shows on the map.
 String get pinPhotoId;/// A one-off message, e.g. after the pin photo changed.
 String? get notice;/// Screen-sized images loaded so far, by photo ID.
 Map<String, Uint8List> get images;/// Photos that couldn't be loaded (e.g. deleted from the gallery).
 Set<String> get failed;/// Photos only in iCloud that couldn't be downloaded (e.g. offline).
 Set<String> get inCloud;
/// Create a copy of PhotoViewerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoViewerStateCopyWith<PhotoViewerState> get copyWith => _$PhotoViewerStateCopyWithImpl<PhotoViewerState>(this as PhotoViewerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhotoViewerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoViewerState&&const DeepCollectionEquality().equals(other.photoIds, _this.photoIds)&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.pinPhotoId, _this.pinPhotoId) || other.pinPhotoId == _this.pinPhotoId)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&const DeepCollectionEquality().equals(other.images, _this.images)&&const DeepCollectionEquality().equals(other.failed, _this.failed)&&const DeepCollectionEquality().equals(other.inCloud, _this.inCloud));
}


@override
int get hashCode {
  final _this = this as PhotoViewerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.photoIds),_this.index,_this.pinPhotoId,_this.notice,const DeepCollectionEquality().hash(_this.images),const DeepCollectionEquality().hash(_this.failed),const DeepCollectionEquality().hash(_this.inCloud));
}

@override
String toString() {
  final _this = this as PhotoViewerState;
  return 'PhotoViewerState(photoIds: ${_this.photoIds}, index: ${_this.index}, pinPhotoId: ${_this.pinPhotoId}, notice: ${_this.notice}, images: ${_this.images}, failed: ${_this.failed}, inCloud: ${_this.inCloud})';
}


}

/// @nodoc
abstract mixin class $PhotoViewerStateCopyWith<$Res>  {
  factory $PhotoViewerStateCopyWith(PhotoViewerState value, $Res Function(PhotoViewerState) _then) = _$PhotoViewerStateCopyWithImpl;
@useResult
$Res call({
 List<String> photoIds, int index, String pinPhotoId, String? notice, Map<String, Uint8List> images, Set<String> failed, Set<String> inCloud
});




}
/// @nodoc
class _$PhotoViewerStateCopyWithImpl<$Res>
    implements $PhotoViewerStateCopyWith<$Res> {
  _$PhotoViewerStateCopyWithImpl(this._self, this._then);

  final PhotoViewerState _self;
  final $Res Function(PhotoViewerState) _then;

/// Create a copy of PhotoViewerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photoIds = null,Object? index = null,Object? pinPhotoId = null,Object? notice = freezed,Object? images = null,Object? failed = null,Object? inCloud = null,}) {
  return _then(PhotoViewerState.showing(
photoIds: null == photoIds ? _self.photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,pinPhotoId: null == pinPhotoId ? _self.pinPhotoId : pinPhotoId // ignore: cast_nullable_to_non_nullable
as String,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as Set<String>,inCloud: null == inCloud ? _self.inCloud : inCloud // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoViewerState].
extension PhotoViewerStatePatterns on PhotoViewerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhotoViewerShowing value)?  showing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhotoViewerShowing() when showing != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhotoViewerShowing value)  showing,}){
final _that = this;
switch (_that) {
case PhotoViewerShowing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhotoViewerShowing value)?  showing,}){
final _that = this;
switch (_that) {
case PhotoViewerShowing() when showing != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> photoIds,  int index,  String pinPhotoId,  String? notice,  Map<String, Uint8List> images,  Set<String> failed,  Set<String> inCloud)?  showing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhotoViewerShowing() when showing != null:
return showing(_that.photoIds,_that.index,_that.pinPhotoId,_that.notice,_that.images,_that.failed,_that.inCloud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> photoIds,  int index,  String pinPhotoId,  String? notice,  Map<String, Uint8List> images,  Set<String> failed,  Set<String> inCloud)  showing,}) {final _that = this;
switch (_that) {
case PhotoViewerShowing():
return showing(_that.photoIds,_that.index,_that.pinPhotoId,_that.notice,_that.images,_that.failed,_that.inCloud);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> photoIds,  int index,  String pinPhotoId,  String? notice,  Map<String, Uint8List> images,  Set<String> failed,  Set<String> inCloud)?  showing,}) {final _that = this;
switch (_that) {
case PhotoViewerShowing() when showing != null:
return showing(_that.photoIds,_that.index,_that.pinPhotoId,_that.notice,_that.images,_that.failed,_that.inCloud);case _:
  return null;

}
}

}

/// @nodoc


class PhotoViewerShowing implements PhotoViewerState {
  const PhotoViewerShowing({required  List<String> photoIds, required this.index, required this.pinPhotoId, this.notice,  Map<String, Uint8List> images = const {},  Set<String> failed = const {},  Set<String> inCloud = const {}}): _photoIds = photoIds,_images = images,_failed = failed,_inCloud = inCloud;
  

/// Gallery asset IDs to swipe through, oldest first.
 final  List<String> _photoIds;
/// Gallery asset IDs to swipe through, oldest first.
@override List<String> get photoIds {
  if (_photoIds is EqualUnmodifiableListView) return _photoIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoIds);
}

/// The photo on screen.
@override final  int index;
/// The photo the place shows on the map.
@override final  String pinPhotoId;
/// A one-off message, e.g. after the pin photo changed.
@override final  String? notice;
/// Screen-sized images loaded so far, by photo ID.
 final  Map<String, Uint8List> _images;
/// Screen-sized images loaded so far, by photo ID.
@override@JsonKey() Map<String, Uint8List> get images {
  if (_images is EqualUnmodifiableMapView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_images);
}

/// Photos that couldn't be loaded (e.g. deleted from the gallery).
 final  Set<String> _failed;
/// Photos that couldn't be loaded (e.g. deleted from the gallery).
@override@JsonKey() Set<String> get failed {
  if (_failed is EqualUnmodifiableSetView) return _failed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_failed);
}

/// Photos only in iCloud that couldn't be downloaded (e.g. offline).
 final  Set<String> _inCloud;
/// Photos only in iCloud that couldn't be downloaded (e.g. offline).
@override@JsonKey() Set<String> get inCloud {
  if (_inCloud is EqualUnmodifiableSetView) return _inCloud;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inCloud);
}


/// Create a copy of PhotoViewerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoViewerShowingCopyWith<PhotoViewerShowing> get copyWith => _$PhotoViewerShowingCopyWithImpl<PhotoViewerShowing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoViewerShowing&&const DeepCollectionEquality().equals(other.photoIds, _photoIds)&&(identical(other.index, index) || other.index == index)&&(identical(other.pinPhotoId, pinPhotoId) || other.pinPhotoId == pinPhotoId)&&(identical(other.notice, notice) || other.notice == notice)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.failed, _failed)&&const DeepCollectionEquality().equals(other.inCloud, _inCloud));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_photoIds),index,pinPhotoId,notice,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_failed),const DeepCollectionEquality().hash(_inCloud));
}

@override
String toString() {
    return 'PhotoViewerState.showing(photoIds: $photoIds, index: $index, pinPhotoId: $pinPhotoId, notice: $notice, images: $images, failed: $failed, inCloud: $inCloud)';
}


}

/// @nodoc
abstract mixin class $PhotoViewerShowingCopyWith<$Res> implements $PhotoViewerStateCopyWith<$Res> {
  factory $PhotoViewerShowingCopyWith(PhotoViewerShowing value, $Res Function(PhotoViewerShowing) _then) = _$PhotoViewerShowingCopyWithImpl;
@override @useResult
$Res call({
 List<String> photoIds, int index, String pinPhotoId, String? notice, Map<String, Uint8List> images, Set<String> failed, Set<String> inCloud
});




}
/// @nodoc
class _$PhotoViewerShowingCopyWithImpl<$Res>
    implements $PhotoViewerShowingCopyWith<$Res> {
  _$PhotoViewerShowingCopyWithImpl(this._self, this._then);

  final PhotoViewerShowing _self;
  final $Res Function(PhotoViewerShowing) _then;

/// Create a copy of PhotoViewerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photoIds = null,Object? index = null,Object? pinPhotoId = null,Object? notice = freezed,Object? images = null,Object? failed = null,Object? inCloud = null,}) {
  return _then(PhotoViewerShowing(
photoIds: null == photoIds ? _self._photoIds : photoIds // ignore: cast_nullable_to_non_nullable
as List<String>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,pinPhotoId: null == pinPhotoId ? _self.pinPhotoId : pinPhotoId // ignore: cast_nullable_to_non_nullable
as String,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,failed: null == failed ? _self._failed : failed // ignore: cast_nullable_to_non_nullable
as Set<String>,inCloud: null == inCloud ? _self._inCloud : inCloud // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
