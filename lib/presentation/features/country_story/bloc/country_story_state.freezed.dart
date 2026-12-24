// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_story_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CountryStoryState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CountryStoryState()';
}


}

/// @nodoc
class $CountryStoryStateCopyWith<$Res>  {
$CountryStoryStateCopyWith(CountryStoryState _, $Res Function(CountryStoryState) __);
}


/// Adds pattern-matching-related methods to [CountryStoryState].
extension CountryStoryStatePatterns on CountryStoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CountryStoryInitial value)?  initial,TResult Function( CountryStoryLoading value)?  loading,TResult Function( CountryStoryPlaying value)?  playing,TResult Function( CountryStoryFinished value)?  finished,TResult Function( CountryStoryError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CountryStoryInitial() when initial != null:
return initial(_that);case CountryStoryLoading() when loading != null:
return loading(_that);case CountryStoryPlaying() when playing != null:
return playing(_that);case CountryStoryFinished() when finished != null:
return finished(_that);case CountryStoryError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CountryStoryInitial value)  initial,required TResult Function( CountryStoryLoading value)  loading,required TResult Function( CountryStoryPlaying value)  playing,required TResult Function( CountryStoryFinished value)  finished,required TResult Function( CountryStoryError value)  error,}){
final _that = this;
switch (_that) {
case CountryStoryInitial():
return initial(_that);case CountryStoryLoading():
return loading(_that);case CountryStoryPlaying():
return playing(_that);case CountryStoryFinished():
return finished(_that);case CountryStoryError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CountryStoryInitial value)?  initial,TResult? Function( CountryStoryLoading value)?  loading,TResult? Function( CountryStoryPlaying value)?  playing,TResult? Function( CountryStoryFinished value)?  finished,TResult? Function( CountryStoryError value)?  error,}){
final _that = this;
switch (_that) {
case CountryStoryInitial() when initial != null:
return initial(_that);case CountryStoryLoading() when loading != null:
return loading(_that);case CountryStoryPlaying() when playing != null:
return playing(_that);case CountryStoryFinished() when finished != null:
return finished(_that);case CountryStoryError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CountryStory story,  int index,  Map<String, Uint8List> previews,  Map<String, Uint8List> images,  Set<String> failed)?  playing,TResult Function()?  finished,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CountryStoryInitial() when initial != null:
return initial();case CountryStoryLoading() when loading != null:
return loading();case CountryStoryPlaying() when playing != null:
return playing(_that.story,_that.index,_that.previews,_that.images,_that.failed);case CountryStoryFinished() when finished != null:
return finished();case CountryStoryError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CountryStory story,  int index,  Map<String, Uint8List> previews,  Map<String, Uint8List> images,  Set<String> failed)  playing,required TResult Function()  finished,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case CountryStoryInitial():
return initial();case CountryStoryLoading():
return loading();case CountryStoryPlaying():
return playing(_that.story,_that.index,_that.previews,_that.images,_that.failed);case CountryStoryFinished():
return finished();case CountryStoryError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CountryStory story,  int index,  Map<String, Uint8List> previews,  Map<String, Uint8List> images,  Set<String> failed)?  playing,TResult? Function()?  finished,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case CountryStoryInitial() when initial != null:
return initial();case CountryStoryLoading() when loading != null:
return loading();case CountryStoryPlaying() when playing != null:
return playing(_that.story,_that.index,_that.previews,_that.images,_that.failed);case CountryStoryFinished() when finished != null:
return finished();case CountryStoryError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CountryStoryInitial implements CountryStoryState {
  const CountryStoryInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CountryStoryState.initial()';
}


}




/// @nodoc


class CountryStoryLoading implements CountryStoryState {
  const CountryStoryLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CountryStoryState.loading()';
}


}




/// @nodoc


class CountryStoryPlaying implements CountryStoryState {
  const CountryStoryPlaying({required this.story, required this.index, required  Map<String, Uint8List> previews, required  Map<String, Uint8List> images, required  Set<String> failed}): _previews = previews,_images = images,_failed = failed;
  

 final  CountryStory story;
/// Index into the story's moments of the photo on screen.
 final  int index;
/// Small, quick-to-load photo bytes by gallery photo ID, shown until
/// the sharp one arrives.
 final  Map<String, Uint8List> _previews;
/// Small, quick-to-load photo bytes by gallery photo ID, shown until
/// the sharp one arrives.
 Map<String, Uint8List> get previews {
  if (_previews is EqualUnmodifiableMapView) return _previews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_previews);
}

/// Screen-sized photo bytes by gallery photo ID. Photos kept only in
/// iCloud are downloaded first, so these can take a while.
 final  Map<String, Uint8List> _images;
/// Screen-sized photo bytes by gallery photo ID. Photos kept only in
/// iCloud are downloaded first, so these can take a while.
 Map<String, Uint8List> get images {
  if (_images is EqualUnmodifiableMapView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_images);
}

/// Photos whose screen-sized image could not be loaded.
 final  Set<String> _failed;
/// Photos whose screen-sized image could not be loaded.
 Set<String> get failed {
  if (_failed is EqualUnmodifiableSetView) return _failed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_failed);
}


/// Create a copy of CountryStoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryStoryPlayingCopyWith<CountryStoryPlaying> get copyWith => _$CountryStoryPlayingCopyWithImpl<CountryStoryPlaying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryPlaying&&(identical(other.story, story) || other.story == story)&&(identical(other.index, index) || other.index == index)&&const DeepCollectionEquality().equals(other.previews, _previews)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.failed, _failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,story,index,const DeepCollectionEquality().hash(_previews),const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_failed));
}

@override
String toString() {
    return 'CountryStoryState.playing(story: $story, index: $index, previews: $previews, images: $images, failed: $failed)';
}


}

/// @nodoc
abstract mixin class $CountryStoryPlayingCopyWith<$Res> implements $CountryStoryStateCopyWith<$Res> {
  factory $CountryStoryPlayingCopyWith(CountryStoryPlaying value, $Res Function(CountryStoryPlaying) _then) = _$CountryStoryPlayingCopyWithImpl;
@useResult
$Res call({
 CountryStory story, int index, Map<String, Uint8List> previews, Map<String, Uint8List> images, Set<String> failed
});




}
/// @nodoc
class _$CountryStoryPlayingCopyWithImpl<$Res>
    implements $CountryStoryPlayingCopyWith<$Res> {
  _$CountryStoryPlayingCopyWithImpl(this._self, this._then);

  final CountryStoryPlaying _self;
  final $Res Function(CountryStoryPlaying) _then;

/// Create a copy of CountryStoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? story = null,Object? index = null,Object? previews = null,Object? images = null,Object? failed = null,}) {
  return _then(CountryStoryPlaying(
story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as CountryStory,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,previews: null == previews ? _self._previews : previews // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,failed: null == failed ? _self._failed : failed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

/// @nodoc


class CountryStoryFinished implements CountryStoryState {
  const CountryStoryFinished();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryFinished);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CountryStoryState.finished()';
}


}




/// @nodoc


class CountryStoryError implements CountryStoryState {
  const CountryStoryError(this.failure);
  

 final  Failure failure;

/// Create a copy of CountryStoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryStoryErrorCopyWith<CountryStoryError> get copyWith => _$CountryStoryErrorCopyWithImpl<CountryStoryError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryStoryError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CountryStoryState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CountryStoryErrorCopyWith<$Res> implements $CountryStoryStateCopyWith<$Res> {
  factory $CountryStoryErrorCopyWith(CountryStoryError value, $Res Function(CountryStoryError) _then) = _$CountryStoryErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$CountryStoryErrorCopyWithImpl<$Res>
    implements $CountryStoryErrorCopyWith<$Res> {
  _$CountryStoryErrorCopyWithImpl(this._self, this._then);

  final CountryStoryError _self;
  final $Res Function(CountryStoryError) _then;

/// Create a copy of CountryStoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CountryStoryError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
