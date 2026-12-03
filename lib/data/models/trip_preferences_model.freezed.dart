// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_preferences_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripPreferencesModel {

 bool get includeHome; Map<String, bool> get countryChoices;
/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripPreferencesModelCopyWith<TripPreferencesModel> get copyWith => _$TripPreferencesModelCopyWithImpl<TripPreferencesModel>(this as TripPreferencesModel, _$identity);

  /// Serializes this TripPreferencesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripPreferencesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripPreferencesModel&&(identical(other.includeHome, _this.includeHome) || other.includeHome == _this.includeHome)&&const DeepCollectionEquality().equals(other.countryChoices, _this.countryChoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripPreferencesModel;
  return Object.hash(runtimeType,_this.includeHome,const DeepCollectionEquality().hash(_this.countryChoices));
}

@override
String toString() {
  final _this = this as TripPreferencesModel;
  return 'TripPreferencesModel(includeHome: ${_this.includeHome}, countryChoices: ${_this.countryChoices})';
}


}

/// @nodoc
abstract mixin class $TripPreferencesModelCopyWith<$Res>  {
  factory $TripPreferencesModelCopyWith(TripPreferencesModel value, $Res Function(TripPreferencesModel) _then) = _$TripPreferencesModelCopyWithImpl;
@useResult
$Res call({
 bool includeHome, Map<String, bool> countryChoices
});




}
/// @nodoc
class _$TripPreferencesModelCopyWithImpl<$Res>
    implements $TripPreferencesModelCopyWith<$Res> {
  _$TripPreferencesModelCopyWithImpl(this._self, this._then);

  final TripPreferencesModel _self;
  final $Res Function(TripPreferencesModel) _then;

/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? includeHome = null,Object? countryChoices = null,}) {
  return _then(TripPreferencesModel(
includeHome: null == includeHome ? _self.includeHome : includeHome // ignore: cast_nullable_to_non_nullable
as bool,countryChoices: null == countryChoices ? _self.countryChoices : countryChoices // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

}


/// Adds pattern-matching-related methods to [TripPreferencesModel].
extension TripPreferencesModelPatterns on TripPreferencesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripPreferencesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripPreferencesModel value)  $default,){
final _that = this;
switch (_that) {
case _TripPreferencesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripPreferencesModel value)?  $default,){
final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool includeHome,  Map<String, bool> countryChoices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
return $default(_that.includeHome,_that.countryChoices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool includeHome,  Map<String, bool> countryChoices)  $default,) {final _that = this;
switch (_that) {
case _TripPreferencesModel():
return $default(_that.includeHome,_that.countryChoices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool includeHome,  Map<String, bool> countryChoices)?  $default,) {final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
return $default(_that.includeHome,_that.countryChoices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripPreferencesModel implements TripPreferencesModel {
  const _TripPreferencesModel({this.includeHome = false,  Map<String, bool> countryChoices = const <String, bool>{}}): _countryChoices = countryChoices;
  factory _TripPreferencesModel.fromJson(Map<String, dynamic> json) => _$TripPreferencesModelFromJson(json);

@override@JsonKey() final  bool includeHome;
 final  Map<String, bool> _countryChoices;
@override@JsonKey() Map<String, bool> get countryChoices {
  if (_countryChoices is EqualUnmodifiableMapView) return _countryChoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countryChoices);
}


/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripPreferencesModelCopyWith<_TripPreferencesModel> get copyWith => __$TripPreferencesModelCopyWithImpl<_TripPreferencesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripPreferencesModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripPreferencesModel&&(identical(other.includeHome, includeHome) || other.includeHome == includeHome)&&const DeepCollectionEquality().equals(other.countryChoices, _countryChoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,includeHome,const DeepCollectionEquality().hash(_countryChoices));
}

@override
String toString() {
    return 'TripPreferencesModel(includeHome: $includeHome, countryChoices: $countryChoices)';
}


}

/// @nodoc
abstract mixin class _$TripPreferencesModelCopyWith<$Res> implements $TripPreferencesModelCopyWith<$Res> {
  factory _$TripPreferencesModelCopyWith(_TripPreferencesModel value, $Res Function(_TripPreferencesModel) _then) = __$TripPreferencesModelCopyWithImpl;
@override @useResult
$Res call({
 bool includeHome, Map<String, bool> countryChoices
});




}
/// @nodoc
class __$TripPreferencesModelCopyWithImpl<$Res>
    implements _$TripPreferencesModelCopyWith<$Res> {
  __$TripPreferencesModelCopyWithImpl(this._self, this._then);

  final _TripPreferencesModel _self;
  final $Res Function(_TripPreferencesModel) _then;

/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? includeHome = null,Object? countryChoices = null,}) {
  return _then(_TripPreferencesModel(
includeHome: null == includeHome ? _self.includeHome : includeHome // ignore: cast_nullable_to_non_nullable
as bool,countryChoices: null == countryChoices ? _self._countryChoices : countryChoices // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}


}

// dart format on
