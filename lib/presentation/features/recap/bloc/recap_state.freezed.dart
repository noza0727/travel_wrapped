// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recap_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecapState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecapState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecapState()';
}


}

/// @nodoc
class $RecapStateCopyWith<$Res>  {
$RecapStateCopyWith(RecapState _, $Res Function(RecapState) __);
}


/// Adds pattern-matching-related methods to [RecapState].
extension RecapStatePatterns on RecapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecapInitial value)?  initial,TResult Function( RecapLoading value)?  loading,TResult Function( RecapLoaded value)?  loaded,TResult Function( RecapError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecapInitial() when initial != null:
return initial(_that);case RecapLoading() when loading != null:
return loading(_that);case RecapLoaded() when loaded != null:
return loaded(_that);case RecapError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecapInitial value)  initial,required TResult Function( RecapLoading value)  loading,required TResult Function( RecapLoaded value)  loaded,required TResult Function( RecapError value)  error,}){
final _that = this;
switch (_that) {
case RecapInitial():
return initial(_that);case RecapLoading():
return loading(_that);case RecapLoaded():
return loaded(_that);case RecapError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecapInitial value)?  initial,TResult? Function( RecapLoading value)?  loading,TResult? Function( RecapLoaded value)?  loaded,TResult? Function( RecapError value)?  error,}){
final _that = this;
switch (_that) {
case RecapInitial() when initial != null:
return initial(_that);case RecapLoading() when loading != null:
return loading(_that);case RecapLoaded() when loaded != null:
return loaded(_that);case RecapError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( TravelRecap recap,  RecapSlide slide,  Map<String, Uint8List> photos,  List<CountryOutline> outlines,  Map<String, GeoPoint> countryLabels)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecapInitial() when initial != null:
return initial();case RecapLoading() when loading != null:
return loading();case RecapLoaded() when loaded != null:
return loaded(_that.recap,_that.slide,_that.photos,_that.outlines,_that.countryLabels);case RecapError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( TravelRecap recap,  RecapSlide slide,  Map<String, Uint8List> photos,  List<CountryOutline> outlines,  Map<String, GeoPoint> countryLabels)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case RecapInitial():
return initial();case RecapLoading():
return loading();case RecapLoaded():
return loaded(_that.recap,_that.slide,_that.photos,_that.outlines,_that.countryLabels);case RecapError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( TravelRecap recap,  RecapSlide slide,  Map<String, Uint8List> photos,  List<CountryOutline> outlines,  Map<String, GeoPoint> countryLabels)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case RecapInitial() when initial != null:
return initial();case RecapLoading() when loading != null:
return loading();case RecapLoaded() when loaded != null:
return loaded(_that.recap,_that.slide,_that.photos,_that.outlines,_that.countryLabels);case RecapError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class RecapInitial implements RecapState {
  const RecapInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecapInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecapState.initial()';
}


}




/// @nodoc


class RecapLoading implements RecapState {
  const RecapLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecapLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecapState.loading()';
}


}




/// @nodoc


class RecapLoaded implements RecapState {
  const RecapLoaded({required this.recap, this.slide = RecapSlide.days,  Map<String, Uint8List> photos = const {},  List<CountryOutline> outlines = const [],  Map<String, GeoPoint> countryLabels = const {}}): _photos = photos,_outlines = outlines,_countryLabels = countryLabels;
  

 final  TravelRecap recap;
/// The slide on screen.
@JsonKey() final  RecapSlide slide;
/// Photo bytes by gallery photo ID, filled in as they load.
 final  Map<String, Uint8List> _photos;
/// Photo bytes by gallery photo ID, filled in as they load.
@JsonKey() Map<String, Uint8List> get photos {
  if (_photos is EqualUnmodifiableMapView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_photos);
}

/// Country borders for the map slides; empty draws no land.
 final  List<CountryOutline> _outlines;
/// Country borders for the map slides; empty draws no land.
@JsonKey() List<CountryOutline> get outlines {
  if (_outlines is EqualUnmodifiableListView) return _outlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outlines);
}

/// Where each country's name goes on a map, by country code.
 final  Map<String, GeoPoint> _countryLabels;
/// Where each country's name goes on a map, by country code.
@JsonKey() Map<String, GeoPoint> get countryLabels {
  if (_countryLabels is EqualUnmodifiableMapView) return _countryLabels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countryLabels);
}


/// Create a copy of RecapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecapLoadedCopyWith<RecapLoaded> get copyWith => _$RecapLoadedCopyWithImpl<RecapLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecapLoaded&&(identical(other.recap, recap) || other.recap == recap)&&(identical(other.slide, slide) || other.slide == slide)&&const DeepCollectionEquality().equals(other.photos, _photos)&&const DeepCollectionEquality().equals(other.outlines, _outlines)&&const DeepCollectionEquality().equals(other.countryLabels, _countryLabels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recap,slide,const DeepCollectionEquality().hash(_photos),const DeepCollectionEquality().hash(_outlines),const DeepCollectionEquality().hash(_countryLabels));
}

@override
String toString() {
    return 'RecapState.loaded(recap: $recap, slide: $slide, photos: $photos, outlines: $outlines, countryLabels: $countryLabels)';
}


}

/// @nodoc
abstract mixin class $RecapLoadedCopyWith<$Res> implements $RecapStateCopyWith<$Res> {
  factory $RecapLoadedCopyWith(RecapLoaded value, $Res Function(RecapLoaded) _then) = _$RecapLoadedCopyWithImpl;
@useResult
$Res call({
 TravelRecap recap, RecapSlide slide, Map<String, Uint8List> photos, List<CountryOutline> outlines, Map<String, GeoPoint> countryLabels
});




}
/// @nodoc
class _$RecapLoadedCopyWithImpl<$Res>
    implements $RecapLoadedCopyWith<$Res> {
  _$RecapLoadedCopyWithImpl(this._self, this._then);

  final RecapLoaded _self;
  final $Res Function(RecapLoaded) _then;

/// Create a copy of RecapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recap = null,Object? slide = null,Object? photos = null,Object? outlines = null,Object? countryLabels = null,}) {
  return _then(RecapLoaded(
recap: null == recap ? _self.recap : recap // ignore: cast_nullable_to_non_nullable
as TravelRecap,slide: null == slide ? _self.slide : slide // ignore: cast_nullable_to_non_nullable
as RecapSlide,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,outlines: null == outlines ? _self._outlines : outlines // ignore: cast_nullable_to_non_nullable
as List<CountryOutline>,countryLabels: null == countryLabels ? _self._countryLabels : countryLabels // ignore: cast_nullable_to_non_nullable
as Map<String, GeoPoint>,
  ));
}


}

/// @nodoc


class RecapError implements RecapState {
  const RecapError(this.message);
  

 final  String message;

/// Create a copy of RecapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecapErrorCopyWith<RecapError> get copyWith => _$RecapErrorCopyWithImpl<RecapError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecapError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'RecapState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $RecapErrorCopyWith<$Res> implements $RecapStateCopyWith<$Res> {
  factory $RecapErrorCopyWith(RecapError value, $Res Function(RecapError) _then) = _$RecapErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$RecapErrorCopyWithImpl<$Res>
    implements $RecapErrorCopyWith<$Res> {
  _$RecapErrorCopyWithImpl(this._self, this._then);

  final RecapError _self;
  final $Res Function(RecapError) _then;

/// Create a copy of RecapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(RecapError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
