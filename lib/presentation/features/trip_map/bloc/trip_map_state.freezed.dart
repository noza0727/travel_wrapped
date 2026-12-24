// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_map_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripMapState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMapState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripMapState()';
}


}

/// @nodoc
class $TripMapStateCopyWith<$Res>  {
$TripMapStateCopyWith(TripMapState _, $Res Function(TripMapState) __);
}


/// Adds pattern-matching-related methods to [TripMapState].
extension TripMapStatePatterns on TripMapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TripMapInitial value)?  initial,TResult Function( TripMapLoading value)?  loading,TResult Function( TripMapLoaded value)?  loaded,TResult Function( TripMapError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TripMapInitial() when initial != null:
return initial(_that);case TripMapLoading() when loading != null:
return loading(_that);case TripMapLoaded() when loaded != null:
return loaded(_that);case TripMapError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TripMapInitial value)  initial,required TResult Function( TripMapLoading value)  loading,required TResult Function( TripMapLoaded value)  loaded,required TResult Function( TripMapError value)  error,}){
final _that = this;
switch (_that) {
case TripMapInitial():
return initial(_that);case TripMapLoading():
return loading(_that);case TripMapLoaded():
return loaded(_that);case TripMapError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TripMapInitial value)?  initial,TResult? Function( TripMapLoading value)?  loading,TResult? Function( TripMapLoaded value)?  loaded,TResult? Function( TripMapError value)?  error,}){
final _that = this;
switch (_that) {
case TripMapInitial() when initial != null:
return initial(_that);case TripMapLoading() when loading != null:
return loading(_that);case TripMapLoaded() when loaded != null:
return loaded(_that);case TripMapError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Journey> journeys,  List<CountryOutline> outlines,  Set<String> visitedCodes,  MapDetails details,  JourneySort sort,  String? selectedId,  int? placeIndex,  Map<String, Uint8List> thumbnails,  Map<GeoPoint, String> placeNames,  GeoPoint? home)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TripMapInitial() when initial != null:
return initial();case TripMapLoading() when loading != null:
return loading();case TripMapLoaded() when loaded != null:
return loaded(_that.journeys,_that.outlines,_that.visitedCodes,_that.details,_that.sort,_that.selectedId,_that.placeIndex,_that.thumbnails,_that.placeNames,_that.home);case TripMapError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Journey> journeys,  List<CountryOutline> outlines,  Set<String> visitedCodes,  MapDetails details,  JourneySort sort,  String? selectedId,  int? placeIndex,  Map<String, Uint8List> thumbnails,  Map<GeoPoint, String> placeNames,  GeoPoint? home)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case TripMapInitial():
return initial();case TripMapLoading():
return loading();case TripMapLoaded():
return loaded(_that.journeys,_that.outlines,_that.visitedCodes,_that.details,_that.sort,_that.selectedId,_that.placeIndex,_that.thumbnails,_that.placeNames,_that.home);case TripMapError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Journey> journeys,  List<CountryOutline> outlines,  Set<String> visitedCodes,  MapDetails details,  JourneySort sort,  String? selectedId,  int? placeIndex,  Map<String, Uint8List> thumbnails,  Map<GeoPoint, String> placeNames,  GeoPoint? home)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case TripMapInitial() when initial != null:
return initial();case TripMapLoading() when loading != null:
return loading();case TripMapLoaded() when loaded != null:
return loaded(_that.journeys,_that.outlines,_that.visitedCodes,_that.details,_that.sort,_that.selectedId,_that.placeIndex,_that.thumbnails,_that.placeNames,_that.home);case TripMapError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TripMapInitial implements TripMapState {
  const TripMapInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMapInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripMapState.initial()';
}


}




/// @nodoc


class TripMapLoading implements TripMapState {
  const TripMapLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMapLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripMapState.loading()';
}


}




/// @nodoc


class TripMapLoaded implements TripMapState {
  const TripMapLoaded({required  List<Journey> journeys, required  List<CountryOutline> outlines, required  Set<String> visitedCodes, this.details = MapDetails.empty, this.sort = JourneySort.newest, this.selectedId, this.placeIndex,  Map<String, Uint8List> thumbnails = const {},  Map<GeoPoint, String> placeNames = const {}, this.home}): _journeys = journeys,_outlines = outlines,_visitedCodes = visitedCodes,_thumbnails = thumbnails,_placeNames = placeNames;
  

/// Every journey, newest first.
 final  List<Journey> _journeys;
/// Every journey, newest first.
 List<Journey> get journeys {
  if (_journeys is EqualUnmodifiableListView) return _journeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_journeys);
}

/// Country borders for the base map.
 final  List<CountryOutline> _outlines;
/// Country borders for the base map.
 List<CountryOutline> get outlines {
  if (_outlines is EqualUnmodifiableListView) return _outlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outlines);
}

/// Countries the user kept (home excluded), filled on the map.
 final  Set<String> _visitedCodes;
/// Countries the user kept (home excluded), filled on the map.
 Set<String> get visitedCodes {
  if (_visitedCodes is EqualUnmodifiableSetView) return _visitedCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_visitedCodes);
}

/// Names, rivers and lakes drawn on the base map.
@JsonKey() final  MapDetails details;
@JsonKey() final  JourneySort sort;
/// The journey in focus; `null` shows all trips.
 final  String? selectedId;
/// The place picked in the trip in focus, as an index into its
/// [Journey.places]; its pin and row are highlighted.
 final  int? placeIndex;
/// Small pin thumbnails by gallery photo ID, loaded as pins show.
 final  Map<String, Uint8List> _thumbnails;
/// Small pin thumbnails by gallery photo ID, loaded as pins show.
@JsonKey() Map<String, Uint8List> get thumbnails {
  if (_thumbnails is EqualUnmodifiableMapView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thumbnails);
}

/// Place names by stop center, looked up as pins show.
 final  Map<GeoPoint, String> _placeNames;
/// Place names by stop center, looked up as pins show.
@JsonKey() Map<GeoPoint, String> get placeNames {
  if (_placeNames is EqualUnmodifiableMapView) return _placeNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_placeNames);
}

/// Home, marked with a 🏠 on the map; `null` without a home. On this
/// device only: never shared.
 final  GeoPoint? home;

/// Create a copy of TripMapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripMapLoadedCopyWith<TripMapLoaded> get copyWith => _$TripMapLoadedCopyWithImpl<TripMapLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMapLoaded&&const DeepCollectionEquality().equals(other.journeys, _journeys)&&const DeepCollectionEquality().equals(other.outlines, _outlines)&&const DeepCollectionEquality().equals(other.visitedCodes, _visitedCodes)&&(identical(other.details, details) || other.details == details)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId)&&(identical(other.placeIndex, placeIndex) || other.placeIndex == placeIndex)&&const DeepCollectionEquality().equals(other.thumbnails, _thumbnails)&&const DeepCollectionEquality().equals(other.placeNames, _placeNames)&&(identical(other.home, home) || other.home == home));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_journeys),const DeepCollectionEquality().hash(_outlines),const DeepCollectionEquality().hash(_visitedCodes),details,sort,selectedId,placeIndex,const DeepCollectionEquality().hash(_thumbnails),const DeepCollectionEquality().hash(_placeNames),home);
}

@override
String toString() {
    return 'TripMapState.loaded(journeys: $journeys, outlines: $outlines, visitedCodes: $visitedCodes, details: $details, sort: $sort, selectedId: $selectedId, placeIndex: $placeIndex, thumbnails: $thumbnails, placeNames: $placeNames, home: $home)';
}


}

/// @nodoc
abstract mixin class $TripMapLoadedCopyWith<$Res> implements $TripMapStateCopyWith<$Res> {
  factory $TripMapLoadedCopyWith(TripMapLoaded value, $Res Function(TripMapLoaded) _then) = _$TripMapLoadedCopyWithImpl;
@useResult
$Res call({
 List<Journey> journeys, List<CountryOutline> outlines, Set<String> visitedCodes, MapDetails details, JourneySort sort, String? selectedId, int? placeIndex, Map<String, Uint8List> thumbnails, Map<GeoPoint, String> placeNames, GeoPoint? home
});




}
/// @nodoc
class _$TripMapLoadedCopyWithImpl<$Res>
    implements $TripMapLoadedCopyWith<$Res> {
  _$TripMapLoadedCopyWithImpl(this._self, this._then);

  final TripMapLoaded _self;
  final $Res Function(TripMapLoaded) _then;

/// Create a copy of TripMapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? journeys = null,Object? outlines = null,Object? visitedCodes = null,Object? details = null,Object? sort = null,Object? selectedId = freezed,Object? placeIndex = freezed,Object? thumbnails = null,Object? placeNames = null,Object? home = freezed,}) {
  return _then(TripMapLoaded(
journeys: null == journeys ? _self._journeys : journeys // ignore: cast_nullable_to_non_nullable
as List<Journey>,outlines: null == outlines ? _self._outlines : outlines // ignore: cast_nullable_to_non_nullable
as List<CountryOutline>,visitedCodes: null == visitedCodes ? _self._visitedCodes : visitedCodes // ignore: cast_nullable_to_non_nullable
as Set<String>,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as MapDetails,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as JourneySort,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,placeIndex: freezed == placeIndex ? _self.placeIndex : placeIndex // ignore: cast_nullable_to_non_nullable
as int?,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,placeNames: null == placeNames ? _self._placeNames : placeNames // ignore: cast_nullable_to_non_nullable
as Map<GeoPoint, String>,home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as GeoPoint?,
  ));
}


}

/// @nodoc


class TripMapError implements TripMapState {
  const TripMapError(this.message);
  

 final  String message;

/// Create a copy of TripMapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripMapErrorCopyWith<TripMapError> get copyWith => _$TripMapErrorCopyWithImpl<TripMapError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMapError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'TripMapState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $TripMapErrorCopyWith<$Res> implements $TripMapStateCopyWith<$Res> {
  factory $TripMapErrorCopyWith(TripMapError value, $Res Function(TripMapError) _then) = _$TripMapErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TripMapErrorCopyWithImpl<$Res>
    implements $TripMapErrorCopyWith<$Res> {
  _$TripMapErrorCopyWithImpl(this._self, this._then);

  final TripMapError _self;
  final $Res Function(TripMapError) _then;

/// Create a copy of TripMapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TripMapError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
