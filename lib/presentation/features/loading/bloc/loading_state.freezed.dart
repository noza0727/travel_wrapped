// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loading_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoundCountry {

 Country get country; Uint8List? get thumbnail;
/// Create a copy of FoundCountry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoundCountryCopyWith<FoundCountry> get copyWith => _$FoundCountryCopyWithImpl<FoundCountry>(this as FoundCountry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FoundCountry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoundCountry&&(identical(other.country, _this.country) || other.country == _this.country)&&const DeepCollectionEquality().equals(other.thumbnail, _this.thumbnail));
}


@override
int get hashCode {
  final _this = this as FoundCountry;
  return Object.hash(runtimeType,_this.country,const DeepCollectionEquality().hash(_this.thumbnail));
}

@override
String toString() {
  final _this = this as FoundCountry;
  return 'FoundCountry(country: ${_this.country}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $FoundCountryCopyWith<$Res>  {
  factory $FoundCountryCopyWith(FoundCountry value, $Res Function(FoundCountry) _then) = _$FoundCountryCopyWithImpl;
@useResult
$Res call({
 Country country, Uint8List? thumbnail
});




}
/// @nodoc
class _$FoundCountryCopyWithImpl<$Res>
    implements $FoundCountryCopyWith<$Res> {
  _$FoundCountryCopyWithImpl(this._self, this._then);

  final FoundCountry _self;
  final $Res Function(FoundCountry) _then;

/// Create a copy of FoundCountry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? country = null,Object? thumbnail = freezed,}) {
  return _then(FoundCountry(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoundCountry].
extension FoundCountryPatterns on FoundCountry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoundCountry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoundCountry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoundCountry value)  $default,){
final _that = this;
switch (_that) {
case _FoundCountry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoundCountry value)?  $default,){
final _that = this;
switch (_that) {
case _FoundCountry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Country country,  Uint8List? thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoundCountry() when $default != null:
return $default(_that.country,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Country country,  Uint8List? thumbnail)  $default,) {final _that = this;
switch (_that) {
case _FoundCountry():
return $default(_that.country,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Country country,  Uint8List? thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _FoundCountry() when $default != null:
return $default(_that.country,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc


class _FoundCountry implements FoundCountry {
  const _FoundCountry({required this.country, this.thumbnail});
  

@override final  Country country;
@override final  Uint8List? thumbnail;

/// Create a copy of FoundCountry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoundCountryCopyWith<_FoundCountry> get copyWith => __$FoundCountryCopyWithImpl<_FoundCountry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoundCountry&&(identical(other.country, country) || other.country == country)&&const DeepCollectionEquality().equals(other.thumbnail, thumbnail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,const DeepCollectionEquality().hash(thumbnail));
}

@override
String toString() {
    return 'FoundCountry(country: $country, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$FoundCountryCopyWith<$Res> implements $FoundCountryCopyWith<$Res> {
  factory _$FoundCountryCopyWith(_FoundCountry value, $Res Function(_FoundCountry) _then) = __$FoundCountryCopyWithImpl;
@override @useResult
$Res call({
 Country country, Uint8List? thumbnail
});




}
/// @nodoc
class __$FoundCountryCopyWithImpl<$Res>
    implements _$FoundCountryCopyWith<$Res> {
  __$FoundCountryCopyWithImpl(this._self, this._then);

  final _FoundCountry _self;
  final $Res Function(_FoundCountry) _then;

/// Create a copy of FoundCountry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? country = null,Object? thumbnail = freezed,}) {
  return _then(_FoundCountry(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}


}

/// @nodoc
mixin _$LoadingState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoadingState()';
}


}

/// @nodoc
class $LoadingStateCopyWith<$Res>  {
$LoadingStateCopyWith(LoadingState _, $Res Function(LoadingState) __);
}


/// Adds pattern-matching-related methods to [LoadingState].
extension LoadingStatePatterns on LoadingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingInitial value)?  initial,TResult Function( LoadingScanning value)?  scanning,TResult Function( LoadingDone value)?  done,TResult Function( LoadingEmpty value)?  empty,TResult Function( LoadingError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingInitial() when initial != null:
return initial(_that);case LoadingScanning() when scanning != null:
return scanning(_that);case LoadingDone() when done != null:
return done(_that);case LoadingEmpty() when empty != null:
return empty(_that);case LoadingError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingInitial value)  initial,required TResult Function( LoadingScanning value)  scanning,required TResult Function( LoadingDone value)  done,required TResult Function( LoadingEmpty value)  empty,required TResult Function( LoadingError value)  error,}){
final _that = this;
switch (_that) {
case LoadingInitial():
return initial(_that);case LoadingScanning():
return scanning(_that);case LoadingDone():
return done(_that);case LoadingEmpty():
return empty(_that);case LoadingError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingInitial value)?  initial,TResult? Function( LoadingScanning value)?  scanning,TResult? Function( LoadingDone value)?  done,TResult? Function( LoadingEmpty value)?  empty,TResult? Function( LoadingError value)?  error,}){
final _that = this;
switch (_that) {
case LoadingInitial() when initial != null:
return initial(_that);case LoadingScanning() when scanning != null:
return scanning(_that);case LoadingDone() when done != null:
return done(_that);case LoadingEmpty() when empty != null:
return empty(_that);case LoadingError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( int photoCount,  List<FoundCountry> found)?  scanning,TResult Function( int photoCount,  List<FoundCountry> found)?  done,TResult Function()?  empty,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingInitial() when initial != null:
return initial();case LoadingScanning() when scanning != null:
return scanning(_that.photoCount,_that.found);case LoadingDone() when done != null:
return done(_that.photoCount,_that.found);case LoadingEmpty() when empty != null:
return empty();case LoadingError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( int photoCount,  List<FoundCountry> found)  scanning,required TResult Function( int photoCount,  List<FoundCountry> found)  done,required TResult Function()  empty,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case LoadingInitial():
return initial();case LoadingScanning():
return scanning(_that.photoCount,_that.found);case LoadingDone():
return done(_that.photoCount,_that.found);case LoadingEmpty():
return empty();case LoadingError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( int photoCount,  List<FoundCountry> found)?  scanning,TResult? Function( int photoCount,  List<FoundCountry> found)?  done,TResult? Function()?  empty,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case LoadingInitial() when initial != null:
return initial();case LoadingScanning() when scanning != null:
return scanning(_that.photoCount,_that.found);case LoadingDone() when done != null:
return done(_that.photoCount,_that.found);case LoadingEmpty() when empty != null:
return empty();case LoadingError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class LoadingInitial implements LoadingState {
  const LoadingInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoadingState.initial()';
}


}




/// @nodoc


class LoadingScanning implements LoadingState {
  const LoadingScanning({required this.photoCount, required  List<FoundCountry> found}): _found = found;
  

 final  int photoCount;
 final  List<FoundCountry> _found;
 List<FoundCountry> get found {
  if (_found is EqualUnmodifiableListView) return _found;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_found);
}


/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingScanningCopyWith<LoadingScanning> get copyWith => _$LoadingScanningCopyWithImpl<LoadingScanning>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingScanning&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other.found, _found));
}


@override
int get hashCode {
    return Object.hash(runtimeType,photoCount,const DeepCollectionEquality().hash(_found));
}

@override
String toString() {
    return 'LoadingState.scanning(photoCount: $photoCount, found: $found)';
}


}

/// @nodoc
abstract mixin class $LoadingScanningCopyWith<$Res> implements $LoadingStateCopyWith<$Res> {
  factory $LoadingScanningCopyWith(LoadingScanning value, $Res Function(LoadingScanning) _then) = _$LoadingScanningCopyWithImpl;
@useResult
$Res call({
 int photoCount, List<FoundCountry> found
});




}
/// @nodoc
class _$LoadingScanningCopyWithImpl<$Res>
    implements $LoadingScanningCopyWith<$Res> {
  _$LoadingScanningCopyWithImpl(this._self, this._then);

  final LoadingScanning _self;
  final $Res Function(LoadingScanning) _then;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photoCount = null,Object? found = null,}) {
  return _then(LoadingScanning(
photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,found: null == found ? _self._found : found // ignore: cast_nullable_to_non_nullable
as List<FoundCountry>,
  ));
}


}

/// @nodoc


class LoadingDone implements LoadingState {
  const LoadingDone({required this.photoCount, required  List<FoundCountry> found}): _found = found;
  

 final  int photoCount;
 final  List<FoundCountry> _found;
 List<FoundCountry> get found {
  if (_found is EqualUnmodifiableListView) return _found;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_found);
}


/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingDoneCopyWith<LoadingDone> get copyWith => _$LoadingDoneCopyWithImpl<LoadingDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDone&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other.found, _found));
}


@override
int get hashCode {
    return Object.hash(runtimeType,photoCount,const DeepCollectionEquality().hash(_found));
}

@override
String toString() {
    return 'LoadingState.done(photoCount: $photoCount, found: $found)';
}


}

/// @nodoc
abstract mixin class $LoadingDoneCopyWith<$Res> implements $LoadingStateCopyWith<$Res> {
  factory $LoadingDoneCopyWith(LoadingDone value, $Res Function(LoadingDone) _then) = _$LoadingDoneCopyWithImpl;
@useResult
$Res call({
 int photoCount, List<FoundCountry> found
});




}
/// @nodoc
class _$LoadingDoneCopyWithImpl<$Res>
    implements $LoadingDoneCopyWith<$Res> {
  _$LoadingDoneCopyWithImpl(this._self, this._then);

  final LoadingDone _self;
  final $Res Function(LoadingDone) _then;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photoCount = null,Object? found = null,}) {
  return _then(LoadingDone(
photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,found: null == found ? _self._found : found // ignore: cast_nullable_to_non_nullable
as List<FoundCountry>,
  ));
}


}

/// @nodoc


class LoadingEmpty implements LoadingState {
  const LoadingEmpty();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoadingState.empty()';
}


}




/// @nodoc


class LoadingError implements LoadingState {
  const LoadingError(this.failure);
  

 final  Failure failure;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingErrorCopyWith<LoadingError> get copyWith => _$LoadingErrorCopyWithImpl<LoadingError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'LoadingState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LoadingErrorCopyWith<$Res> implements $LoadingStateCopyWith<$Res> {
  factory $LoadingErrorCopyWith(LoadingError value, $Res Function(LoadingError) _then) = _$LoadingErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$LoadingErrorCopyWithImpl<$Res>
    implements $LoadingErrorCopyWith<$Res> {
  _$LoadingErrorCopyWithImpl(this._self, this._then);

  final LoadingError _self;
  final $Res Function(LoadingError) _then;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(LoadingError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
