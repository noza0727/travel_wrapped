// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'your_countries_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$YourCountriesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is YourCountriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'YourCountriesState()';
}


}

/// @nodoc
class $YourCountriesStateCopyWith<$Res>  {
$YourCountriesStateCopyWith(YourCountriesState _, $Res Function(YourCountriesState) __);
}


/// Adds pattern-matching-related methods to [YourCountriesState].
extension YourCountriesStatePatterns on YourCountriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( YourCountriesInitial value)?  initial,TResult Function( YourCountriesLoading value)?  loading,TResult Function( YourCountriesLoaded value)?  loaded,TResult Function( YourCountriesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case YourCountriesInitial() when initial != null:
return initial(_that);case YourCountriesLoading() when loading != null:
return loading(_that);case YourCountriesLoaded() when loaded != null:
return loaded(_that);case YourCountriesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( YourCountriesInitial value)  initial,required TResult Function( YourCountriesLoading value)  loading,required TResult Function( YourCountriesLoaded value)  loaded,required TResult Function( YourCountriesError value)  error,}){
final _that = this;
switch (_that) {
case YourCountriesInitial():
return initial(_that);case YourCountriesLoading():
return loading(_that);case YourCountriesLoaded():
return loaded(_that);case YourCountriesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( YourCountriesInitial value)?  initial,TResult? Function( YourCountriesLoading value)?  loading,TResult? Function( YourCountriesLoaded value)?  loaded,TResult? Function( YourCountriesError value)?  error,}){
final _that = this;
switch (_that) {
case YourCountriesInitial() when initial != null:
return initial(_that);case YourCountriesLoading() when loading != null:
return loading(_that);case YourCountriesLoaded() when loaded != null:
return loaded(_that);case YourCountriesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( HomeArea? home,  List<CountryVisit> visits,  TripPreferences preferences,  Map<String, Uint8List> thumbnails,  List<CountryOutline> outlines,  bool savingHome,  AppNotice? notice)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case YourCountriesInitial() when initial != null:
return initial();case YourCountriesLoading() when loading != null:
return loading();case YourCountriesLoaded() when loaded != null:
return loaded(_that.home,_that.visits,_that.preferences,_that.thumbnails,_that.outlines,_that.savingHome,_that.notice);case YourCountriesError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( HomeArea? home,  List<CountryVisit> visits,  TripPreferences preferences,  Map<String, Uint8List> thumbnails,  List<CountryOutline> outlines,  bool savingHome,  AppNotice? notice)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case YourCountriesInitial():
return initial();case YourCountriesLoading():
return loading();case YourCountriesLoaded():
return loaded(_that.home,_that.visits,_that.preferences,_that.thumbnails,_that.outlines,_that.savingHome,_that.notice);case YourCountriesError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( HomeArea? home,  List<CountryVisit> visits,  TripPreferences preferences,  Map<String, Uint8List> thumbnails,  List<CountryOutline> outlines,  bool savingHome,  AppNotice? notice)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case YourCountriesInitial() when initial != null:
return initial();case YourCountriesLoading() when loading != null:
return loading();case YourCountriesLoaded() when loaded != null:
return loaded(_that.home,_that.visits,_that.preferences,_that.thumbnails,_that.outlines,_that.savingHome,_that.notice);case YourCountriesError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class YourCountriesInitial implements YourCountriesState {
  const YourCountriesInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is YourCountriesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'YourCountriesState.initial()';
}


}




/// @nodoc


class YourCountriesLoading implements YourCountriesState {
  const YourCountriesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is YourCountriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'YourCountriesState.loading()';
}


}




/// @nodoc


class YourCountriesLoaded implements YourCountriesState {
  const YourCountriesLoaded({required this.home, required  List<CountryVisit> visits, required this.preferences, required  Map<String, Uint8List> thumbnails,  List<CountryOutline> outlines = const <CountryOutline>[], this.savingHome = false, this.notice}): _visits = visits,_thumbnails = thumbnails,_outlines = outlines;
  

 final  HomeArea? home;
 final  List<CountryVisit> _visits;
 List<CountryVisit> get visits {
  if (_visits is EqualUnmodifiableListView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visits);
}

 final  TripPreferences preferences;
/// Thumbnail bytes by gallery photo ID; filled in after the list shows.
 final  Map<String, Uint8List> _thumbnails;
/// Thumbnail bytes by gallery photo ID; filled in after the list shows.
 Map<String, Uint8List> get thumbnails {
  if (_thumbnails is EqualUnmodifiableMapView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thumbnails);
}

/// Country borders for the small map around home; empty until loaded.
 final  List<CountryOutline> _outlines;
/// Country borders for the small map around home; empty until loaded.
@JsonKey() List<CountryOutline> get outlines {
  if (_outlines is EqualUnmodifiableListView) return _outlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outlines);
}

/// Whether a home choice is being saved.
@JsonKey() final  bool savingHome;
/// One-off message for a snackbar, e.g. when saving failed.
 final  AppNotice? notice;

/// Create a copy of YourCountriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YourCountriesLoadedCopyWith<YourCountriesLoaded> get copyWith => _$YourCountriesLoadedCopyWithImpl<YourCountriesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is YourCountriesLoaded&&(identical(other.home, home) || other.home == home)&&const DeepCollectionEquality().equals(other.visits, _visits)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&const DeepCollectionEquality().equals(other.thumbnails, _thumbnails)&&const DeepCollectionEquality().equals(other.outlines, _outlines)&&(identical(other.savingHome, savingHome) || other.savingHome == savingHome)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,home,const DeepCollectionEquality().hash(_visits),preferences,const DeepCollectionEquality().hash(_thumbnails),const DeepCollectionEquality().hash(_outlines),savingHome,notice);
}

@override
String toString() {
    return 'YourCountriesState.loaded(home: $home, visits: $visits, preferences: $preferences, thumbnails: $thumbnails, outlines: $outlines, savingHome: $savingHome, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $YourCountriesLoadedCopyWith<$Res> implements $YourCountriesStateCopyWith<$Res> {
  factory $YourCountriesLoadedCopyWith(YourCountriesLoaded value, $Res Function(YourCountriesLoaded) _then) = _$YourCountriesLoadedCopyWithImpl;
@useResult
$Res call({
 HomeArea? home, List<CountryVisit> visits, TripPreferences preferences, Map<String, Uint8List> thumbnails, List<CountryOutline> outlines, bool savingHome, AppNotice? notice
});




}
/// @nodoc
class _$YourCountriesLoadedCopyWithImpl<$Res>
    implements $YourCountriesLoadedCopyWith<$Res> {
  _$YourCountriesLoadedCopyWithImpl(this._self, this._then);

  final YourCountriesLoaded _self;
  final $Res Function(YourCountriesLoaded) _then;

/// Create a copy of YourCountriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? home = freezed,Object? visits = null,Object? preferences = null,Object? thumbnails = null,Object? outlines = null,Object? savingHome = null,Object? notice = freezed,}) {
  return _then(YourCountriesLoaded(
home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as HomeArea?,visits: null == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as List<CountryVisit>,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as TripPreferences,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as Map<String, Uint8List>,outlines: null == outlines ? _self._outlines : outlines // ignore: cast_nullable_to_non_nullable
as List<CountryOutline>,savingHome: null == savingHome ? _self.savingHome : savingHome // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppNotice?,
  ));
}


}

/// @nodoc


class YourCountriesError implements YourCountriesState {
  const YourCountriesError(this.failure);
  

 final  Failure failure;

/// Create a copy of YourCountriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YourCountriesErrorCopyWith<YourCountriesError> get copyWith => _$YourCountriesErrorCopyWithImpl<YourCountriesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is YourCountriesError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'YourCountriesState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $YourCountriesErrorCopyWith<$Res> implements $YourCountriesStateCopyWith<$Res> {
  factory $YourCountriesErrorCopyWith(YourCountriesError value, $Res Function(YourCountriesError) _then) = _$YourCountriesErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$YourCountriesErrorCopyWithImpl<$Res>
    implements $YourCountriesErrorCopyWith<$Res> {
  _$YourCountriesErrorCopyWithImpl(this._self, this._then);

  final YourCountriesError _self;
  final $Res Function(YourCountriesError) _then;

/// Create a copy of YourCountriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(YourCountriesError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
