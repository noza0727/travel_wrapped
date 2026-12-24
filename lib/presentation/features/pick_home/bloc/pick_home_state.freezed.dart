// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pick_home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickHomeState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickHomeState()';
}


}

/// @nodoc
class $PickHomeStateCopyWith<$Res>  {
$PickHomeStateCopyWith(PickHomeState _, $Res Function(PickHomeState) __);
}


/// Adds pattern-matching-related methods to [PickHomeState].
extension PickHomeStatePatterns on PickHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PickHomeInitial value)?  initial,TResult Function( PickHomeLoading value)?  loading,TResult Function( PickHomeReady value)?  ready,TResult Function( PickHomeSaved value)?  saved,TResult Function( PickHomeError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PickHomeInitial() when initial != null:
return initial(_that);case PickHomeLoading() when loading != null:
return loading(_that);case PickHomeReady() when ready != null:
return ready(_that);case PickHomeSaved() when saved != null:
return saved(_that);case PickHomeError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PickHomeInitial value)  initial,required TResult Function( PickHomeLoading value)  loading,required TResult Function( PickHomeReady value)  ready,required TResult Function( PickHomeSaved value)  saved,required TResult Function( PickHomeError value)  error,}){
final _that = this;
switch (_that) {
case PickHomeInitial():
return initial(_that);case PickHomeLoading():
return loading(_that);case PickHomeReady():
return ready(_that);case PickHomeSaved():
return saved(_that);case PickHomeError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PickHomeInitial value)?  initial,TResult? Function( PickHomeLoading value)?  loading,TResult? Function( PickHomeReady value)?  ready,TResult? Function( PickHomeSaved value)?  saved,TResult? Function( PickHomeError value)?  error,}){
final _that = this;
switch (_that) {
case PickHomeInitial() when initial != null:
return initial(_that);case PickHomeLoading() when loading != null:
return loading(_that);case PickHomeReady() when ready != null:
return ready(_that);case PickHomeSaved() when saved != null:
return saved(_that);case PickHomeError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CountryOutline> outlines,  GeoPoint? start,  GeoPoint? picked,  Country? pickedCountry,  bool onWater,  bool saving,  AppNotice? notice)?  ready,TResult Function()?  saved,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PickHomeInitial() when initial != null:
return initial();case PickHomeLoading() when loading != null:
return loading();case PickHomeReady() when ready != null:
return ready(_that.outlines,_that.start,_that.picked,_that.pickedCountry,_that.onWater,_that.saving,_that.notice);case PickHomeSaved() when saved != null:
return saved();case PickHomeError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CountryOutline> outlines,  GeoPoint? start,  GeoPoint? picked,  Country? pickedCountry,  bool onWater,  bool saving,  AppNotice? notice)  ready,required TResult Function()  saved,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case PickHomeInitial():
return initial();case PickHomeLoading():
return loading();case PickHomeReady():
return ready(_that.outlines,_that.start,_that.picked,_that.pickedCountry,_that.onWater,_that.saving,_that.notice);case PickHomeSaved():
return saved();case PickHomeError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CountryOutline> outlines,  GeoPoint? start,  GeoPoint? picked,  Country? pickedCountry,  bool onWater,  bool saving,  AppNotice? notice)?  ready,TResult? Function()?  saved,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case PickHomeInitial() when initial != null:
return initial();case PickHomeLoading() when loading != null:
return loading();case PickHomeReady() when ready != null:
return ready(_that.outlines,_that.start,_that.picked,_that.pickedCountry,_that.onWater,_that.saving,_that.notice);case PickHomeSaved() when saved != null:
return saved();case PickHomeError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PickHomeInitial implements PickHomeState {
  const PickHomeInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickHomeState.initial()';
}


}




/// @nodoc


class PickHomeLoading implements PickHomeState {
  const PickHomeLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickHomeState.loading()';
}


}




/// @nodoc


class PickHomeReady implements PickHomeState {
  const PickHomeReady({required  List<CountryOutline> outlines, required this.start, this.picked, this.pickedCountry, this.onWater = false, this.saving = false, this.notice}): _outlines = outlines;
  

 final  List<CountryOutline> _outlines;
 List<CountryOutline> get outlines {
  if (_outlines is EqualUnmodifiableListView) return _outlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outlines);
}

/// Where the map opens: the detected home, or `null` for the world.
 final  GeoPoint? start;
/// The point the user tapped, if any.
 final  GeoPoint? picked;
/// Country under [picked]; `null` while unknown or on water.
 final  Country? pickedCountry;
/// Whether the last tap landed in open sea.
@JsonKey() final  bool onWater;
@JsonKey() final  bool saving;
/// One-off message for a snackbar, e.g. when saving failed.
 final  AppNotice? notice;

/// Create a copy of PickHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickHomeReadyCopyWith<PickHomeReady> get copyWith => _$PickHomeReadyCopyWithImpl<PickHomeReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeReady&&const DeepCollectionEquality().equals(other.outlines, _outlines)&&(identical(other.start, start) || other.start == start)&&(identical(other.picked, picked) || other.picked == picked)&&(identical(other.pickedCountry, pickedCountry) || other.pickedCountry == pickedCountry)&&(identical(other.onWater, onWater) || other.onWater == onWater)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_outlines),start,picked,pickedCountry,onWater,saving,notice);
}

@override
String toString() {
    return 'PickHomeState.ready(outlines: $outlines, start: $start, picked: $picked, pickedCountry: $pickedCountry, onWater: $onWater, saving: $saving, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $PickHomeReadyCopyWith<$Res> implements $PickHomeStateCopyWith<$Res> {
  factory $PickHomeReadyCopyWith(PickHomeReady value, $Res Function(PickHomeReady) _then) = _$PickHomeReadyCopyWithImpl;
@useResult
$Res call({
 List<CountryOutline> outlines, GeoPoint? start, GeoPoint? picked, Country? pickedCountry, bool onWater, bool saving, AppNotice? notice
});




}
/// @nodoc
class _$PickHomeReadyCopyWithImpl<$Res>
    implements $PickHomeReadyCopyWith<$Res> {
  _$PickHomeReadyCopyWithImpl(this._self, this._then);

  final PickHomeReady _self;
  final $Res Function(PickHomeReady) _then;

/// Create a copy of PickHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outlines = null,Object? start = freezed,Object? picked = freezed,Object? pickedCountry = freezed,Object? onWater = null,Object? saving = null,Object? notice = freezed,}) {
  return _then(PickHomeReady(
outlines: null == outlines ? _self._outlines : outlines // ignore: cast_nullable_to_non_nullable
as List<CountryOutline>,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as GeoPoint?,picked: freezed == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as GeoPoint?,pickedCountry: freezed == pickedCountry ? _self.pickedCountry : pickedCountry // ignore: cast_nullable_to_non_nullable
as Country?,onWater: null == onWater ? _self.onWater : onWater // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppNotice?,
  ));
}


}

/// @nodoc


class PickHomeSaved implements PickHomeState {
  const PickHomeSaved();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickHomeState.saved()';
}


}




/// @nodoc


class PickHomeError implements PickHomeState {
  const PickHomeError(this.failure);
  

 final  Failure failure;

/// Create a copy of PickHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickHomeErrorCopyWith<PickHomeError> get copyWith => _$PickHomeErrorCopyWithImpl<PickHomeError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickHomeError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PickHomeState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PickHomeErrorCopyWith<$Res> implements $PickHomeStateCopyWith<$Res> {
  factory $PickHomeErrorCopyWith(PickHomeError value, $Res Function(PickHomeError) _then) = _$PickHomeErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PickHomeErrorCopyWithImpl<$Res>
    implements $PickHomeErrorCopyWith<$Res> {
  _$PickHomeErrorCopyWithImpl(this._self, this._then);

  final PickHomeError _self;
  final $Res Function(PickHomeError) _then;

/// Create a copy of PickHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PickHomeError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
