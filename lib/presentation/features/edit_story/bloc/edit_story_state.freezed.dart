// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_story_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditStoryState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditStoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditStoryState()';
}


}

/// @nodoc
class $EditStoryStateCopyWith<$Res>  {
$EditStoryStateCopyWith(EditStoryState _, $Res Function(EditStoryState) __);
}


/// Adds pattern-matching-related methods to [EditStoryState].
extension EditStoryStatePatterns on EditStoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EditStoryInitial value)?  initial,TResult Function( EditStoryLoading value)?  loading,TResult Function( EditStoryLoaded value)?  loaded,TResult Function( EditStoryError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EditStoryInitial() when initial != null:
return initial(_that);case EditStoryLoading() when loading != null:
return loading(_that);case EditStoryLoaded() when loaded != null:
return loaded(_that);case EditStoryError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EditStoryInitial value)  initial,required TResult Function( EditStoryLoading value)  loading,required TResult Function( EditStoryLoaded value)  loaded,required TResult Function( EditStoryError value)  error,}){
final _that = this;
switch (_that) {
case EditStoryInitial():
return initial(_that);case EditStoryLoading():
return loading(_that);case EditStoryLoaded():
return loaded(_that);case EditStoryError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EditStoryInitial value)?  initial,TResult? Function( EditStoryLoading value)?  loading,TResult? Function( EditStoryLoaded value)?  loaded,TResult? Function( EditStoryError value)?  error,}){
final _that = this;
switch (_that) {
case EditStoryInitial() when initial != null:
return initial(_that);case EditStoryLoading() when loading != null:
return loading(_that);case EditStoryLoaded() when loaded != null:
return loaded(_that);case EditStoryError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CountryAlbum album,  Map<String, Uint8List> thumbnails,  Map<String, Uint8List> screenPhotos,  Set<String> failedScreenPhotos,  AppNotice? notice)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EditStoryInitial() when initial != null:
return initial();case EditStoryLoading() when loading != null:
return loading();case EditStoryLoaded() when loaded != null:
return loaded(_that.album,_that.thumbnails,_that.screenPhotos,_that.failedScreenPhotos,_that.notice);case EditStoryError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CountryAlbum album,  Map<String, Uint8List> thumbnails,  Map<String, Uint8List> screenPhotos,  Set<String> failedScreenPhotos,  AppNotice? notice)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case EditStoryInitial():
return initial();case EditStoryLoading():
return loading();case EditStoryLoaded():
return loaded(_that.album,_that.thumbnails,_that.screenPhotos,_that.failedScreenPhotos,_that.notice);case EditStoryError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CountryAlbum album,  Map<String, Uint8List> thumbnails,  Map<String, Uint8List> screenPhotos,  Set<String> failedScreenPhotos,  AppNotice? notice)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case EditStoryInitial() when initial != null:
return initial();case EditStoryLoading() when loading != null:
return loading();case EditStoryLoaded() when loaded != null:
return loaded(_that.album,_that.thumbnails,_that.screenPhotos,_that.failedScreenPhotos,_that.notice);case EditStoryError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class EditStoryInitial implements EditStoryState {
  const EditStoryInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditStoryInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditStoryState.initial()';
}


}




/// @nodoc


class EditStoryLoading implements EditStoryState {
  const EditStoryLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditStoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditStoryState.loading()';
}


}




/// @nodoc


class EditStoryLoaded implements EditStoryState {
  const EditStoryLoaded({required this.album, required  Map<String, Uint8List> thumbnails,  Map<String, Uint8List> screenPhotos = const <String, Uint8List>{},  Set<String> failedScreenPhotos = const <String>{}, this.notice}): _thumbnails = thumbnails,_screenPhotos = screenPhotos,_failedScreenPhotos = failedScreenPhotos;
  

 final  CountryAlbum album;
/// Thumbnail bytes by gallery photo ID, loaded as tiles appear.
 final  Map<String, Uint8List> _thumbnails;
/// Thumbnail bytes by gallery photo ID, loaded as tiles appear.
 Map<String, Uint8List> get thumbnails {
  if (_thumbnails is EqualUnmodifiableMapView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thumbnails);
}

/// Screen-sized bytes by gallery photo ID, for the full-screen preview.
 final  Map<String, Uint8List> _screenPhotos;
/// Screen-sized bytes by gallery photo ID, for the full-screen preview.
@JsonKey() Map<String, Uint8List> get screenPhotos {
  if (_screenPhotos is EqualUnmodifiableMapView) return _screenPhotos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_screenPhotos);
}

/// Photos whose screen-sized image could not be loaded.
 final  Set<String> _failedScreenPhotos;
/// Photos whose screen-sized image could not be loaded.
@JsonKey() Set<String> get failedScreenPhotos {
  if (_failedScreenPhotos is EqualUnmodifiableSetView) return _failedScreenPhotos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_failedScreenPhotos);
}

/// One-off message for a snackbar, e.g. when saving failed.
 final  AppNotice? notice;

/// Create a copy of EditStoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditStoryLoadedCopyWith<EditStoryLoaded> get copyWith => _$EditStoryLoadedCopyWithImpl<EditStoryLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditStoryLoaded&&(identical(other.album, album) || other.album == album)&&const DeepCollectionEquality().equals(other.thumbnails, _thumbnails)&&const DeepCollectionEquality().equals(other.screenPhotos, _screenPhotos)&&const DeepCollectionEquality().equals(other.failedScreenPhotos, _failedScreenPhotos)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,album,const DeepCollectionEquality().hash(_thumbnails),const DeepCollectionEquality().hash(_screenPhotos),const DeepCollectionEquality().hash(_failedScreenPhotos),notice);
}

@override
String toString() {
    return 'EditStoryState.loaded(album: $album, thumbnails: $thumbnails, screenPhotos: $screenPhotos, failedScreenPhotos: $failedScreenPhotos, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $EditStoryLoadedCopyWith<$Res> implements $EditStoryStateCopyWith<$Res> {
  factory $EditStoryLoadedCopyWith(EditStoryLoaded value, $Res Function(EditStoryLoaded) _then) = _$EditStoryLoadedCopyWithImpl;
@useResult
$Res call({
 CountryAlbum album, Map<String, Uint8List> thumbnails, Map<String, Uint8List> screenPhotos, Set<String> failedScreenPhotos, AppNotice? notice
});




}
/// @nodoc
class _$EditStoryLoadedCopyWithImpl<$Res>
    implements $EditStoryLoadedCopyWith<$Res> {
  _$EditStoryLoadedCopyWithImpl(this._self, this._then);

  final EditStoryLoaded _self;
  final $Res Function(EditStoryLoaded) _then;

/// Create a copy of EditStoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? album = null,Object? thumbnails = null,Object? screenPhotos = null,Object? failedScreenPhotos = null,Object? notice = freezed,}) {
  return _then(EditStoryLoaded(
album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as CountryAlbum,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,screenPhotos: null == screenPhotos ? _self._screenPhotos : screenPhotos // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,failedScreenPhotos: null == failedScreenPhotos ? _self._failedScreenPhotos : failedScreenPhotos // ignore: cast_nullable_to_non_nullable
as Set<String>,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppNotice?,
  ));
}


}

/// @nodoc


class EditStoryError implements EditStoryState {
  const EditStoryError(this.failure);
  

 final  Failure failure;

/// Create a copy of EditStoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditStoryErrorCopyWith<EditStoryError> get copyWith => _$EditStoryErrorCopyWithImpl<EditStoryError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditStoryError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'EditStoryState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $EditStoryErrorCopyWith<$Res> implements $EditStoryStateCopyWith<$Res> {
  factory $EditStoryErrorCopyWith(EditStoryError value, $Res Function(EditStoryError) _then) = _$EditStoryErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$EditStoryErrorCopyWithImpl<$Res>
    implements $EditStoryErrorCopyWith<$Res> {
  _$EditStoryErrorCopyWithImpl(this._self, this._then);

  final EditStoryError _self;
  final $Res Function(EditStoryError) _then;

/// Create a copy of EditStoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(EditStoryError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
