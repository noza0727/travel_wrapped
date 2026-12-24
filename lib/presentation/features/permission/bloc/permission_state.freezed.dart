// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'permission_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PermissionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PermissionState()';
}


}

/// @nodoc
class $PermissionStateCopyWith<$Res>  {
$PermissionStateCopyWith(PermissionState _, $Res Function(PermissionState) __);
}


/// Adds pattern-matching-related methods to [PermissionState].
extension PermissionStatePatterns on PermissionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PermissionInitial value)?  initial,TResult Function( PermissionRequesting value)?  requesting,TResult Function( PermissionGranted value)?  granted,TResult Function( PermissionDenied value)?  denied,TResult Function( PermissionError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PermissionInitial() when initial != null:
return initial(_that);case PermissionRequesting() when requesting != null:
return requesting(_that);case PermissionGranted() when granted != null:
return granted(_that);case PermissionDenied() when denied != null:
return denied(_that);case PermissionError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PermissionInitial value)  initial,required TResult Function( PermissionRequesting value)  requesting,required TResult Function( PermissionGranted value)  granted,required TResult Function( PermissionDenied value)  denied,required TResult Function( PermissionError value)  error,}){
final _that = this;
switch (_that) {
case PermissionInitial():
return initial(_that);case PermissionRequesting():
return requesting(_that);case PermissionGranted():
return granted(_that);case PermissionDenied():
return denied(_that);case PermissionError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PermissionInitial value)?  initial,TResult? Function( PermissionRequesting value)?  requesting,TResult? Function( PermissionGranted value)?  granted,TResult? Function( PermissionDenied value)?  denied,TResult? Function( PermissionError value)?  error,}){
final _that = this;
switch (_that) {
case PermissionInitial() when initial != null:
return initial(_that);case PermissionRequesting() when requesting != null:
return requesting(_that);case PermissionGranted() when granted != null:
return granted(_that);case PermissionDenied() when denied != null:
return denied(_that);case PermissionError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  requesting,TResult Function()?  granted,TResult Function()?  denied,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PermissionInitial() when initial != null:
return initial();case PermissionRequesting() when requesting != null:
return requesting();case PermissionGranted() when granted != null:
return granted();case PermissionDenied() when denied != null:
return denied();case PermissionError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  requesting,required TResult Function()  granted,required TResult Function()  denied,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case PermissionInitial():
return initial();case PermissionRequesting():
return requesting();case PermissionGranted():
return granted();case PermissionDenied():
return denied();case PermissionError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  requesting,TResult? Function()?  granted,TResult? Function()?  denied,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case PermissionInitial() when initial != null:
return initial();case PermissionRequesting() when requesting != null:
return requesting();case PermissionGranted() when granted != null:
return granted();case PermissionDenied() when denied != null:
return denied();case PermissionError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PermissionInitial implements PermissionState {
  const PermissionInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PermissionState.initial()';
}


}




/// @nodoc


class PermissionRequesting implements PermissionState {
  const PermissionRequesting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionRequesting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PermissionState.requesting()';
}


}




/// @nodoc


class PermissionGranted implements PermissionState {
  const PermissionGranted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionGranted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PermissionState.granted()';
}


}




/// @nodoc


class PermissionDenied implements PermissionState {
  const PermissionDenied();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionDenied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PermissionState.denied()';
}


}




/// @nodoc


class PermissionError implements PermissionState {
  const PermissionError(this.failure);
  

 final  Failure failure;

/// Create a copy of PermissionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionErrorCopyWith<PermissionError> get copyWith => _$PermissionErrorCopyWithImpl<PermissionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PermissionState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PermissionErrorCopyWith<$Res> implements $PermissionStateCopyWith<$Res> {
  factory $PermissionErrorCopyWith(PermissionError value, $Res Function(PermissionError) _then) = _$PermissionErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PermissionErrorCopyWithImpl<$Res>
    implements $PermissionErrorCopyWith<$Res> {
  _$PermissionErrorCopyWithImpl(this._self, this._then);

  final PermissionError _self;
  final $Res Function(PermissionError) _then;

/// Create a copy of PermissionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PermissionError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
