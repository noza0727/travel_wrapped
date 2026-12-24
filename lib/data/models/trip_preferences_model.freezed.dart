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

 bool get includeHome; Map<String, bool> get countryChoices; GeoPointModel? get confirmedHome; bool get homeRejected;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripPreferencesModel&&(identical(other.includeHome, _this.includeHome) || other.includeHome == _this.includeHome)&&const DeepCollectionEquality().equals(other.countryChoices, _this.countryChoices)&&(identical(other.confirmedHome, _this.confirmedHome) || other.confirmedHome == _this.confirmedHome)&&(identical(other.homeRejected, _this.homeRejected) || other.homeRejected == _this.homeRejected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripPreferencesModel;
  return Object.hash(runtimeType,_this.includeHome,const DeepCollectionEquality().hash(_this.countryChoices),_this.confirmedHome,_this.homeRejected);
}

@override
String toString() {
  final _this = this as TripPreferencesModel;
  return 'TripPreferencesModel(includeHome: ${_this.includeHome}, countryChoices: ${_this.countryChoices}, confirmedHome: ${_this.confirmedHome}, homeRejected: ${_this.homeRejected})';
}


}

/// @nodoc
abstract mixin class $TripPreferencesModelCopyWith<$Res>  {
  factory $TripPreferencesModelCopyWith(TripPreferencesModel value, $Res Function(TripPreferencesModel) _then) = _$TripPreferencesModelCopyWithImpl;
@useResult
$Res call({
 bool includeHome, Map<String, bool> countryChoices, GeoPointModel? confirmedHome, bool homeRejected
});


$GeoPointModelCopyWith<$Res>? get confirmedHome;

}
/// @nodoc
class _$TripPreferencesModelCopyWithImpl<$Res>
    implements $TripPreferencesModelCopyWith<$Res> {
  _$TripPreferencesModelCopyWithImpl(this._self, this._then);

  final TripPreferencesModel _self;
  final $Res Function(TripPreferencesModel) _then;

/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? includeHome = null,Object? countryChoices = null,Object? confirmedHome = freezed,Object? homeRejected = null,}) {
  return _then(TripPreferencesModel(
includeHome: null == includeHome ? _self.includeHome : includeHome // ignore: cast_nullable_to_non_nullable
as bool,countryChoices: null == countryChoices ? _self.countryChoices : countryChoices // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,confirmedHome: freezed == confirmedHome ? _self.confirmedHome : confirmedHome // ignore: cast_nullable_to_non_nullable
as GeoPointModel?,homeRejected: null == homeRejected ? _self.homeRejected : homeRejected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointModelCopyWith<$Res>? get confirmedHome {
    if (_self.confirmedHome == null) {
    return null;
  }

  return $GeoPointModelCopyWith<$Res>(_self.confirmedHome!, (value) {
    return _then(_self.copyWith(confirmedHome: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool includeHome,  Map<String, bool> countryChoices,  GeoPointModel? confirmedHome,  bool homeRejected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
return $default(_that.includeHome,_that.countryChoices,_that.confirmedHome,_that.homeRejected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool includeHome,  Map<String, bool> countryChoices,  GeoPointModel? confirmedHome,  bool homeRejected)  $default,) {final _that = this;
switch (_that) {
case _TripPreferencesModel():
return $default(_that.includeHome,_that.countryChoices,_that.confirmedHome,_that.homeRejected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool includeHome,  Map<String, bool> countryChoices,  GeoPointModel? confirmedHome,  bool homeRejected)?  $default,) {final _that = this;
switch (_that) {
case _TripPreferencesModel() when $default != null:
return $default(_that.includeHome,_that.countryChoices,_that.confirmedHome,_that.homeRejected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripPreferencesModel implements TripPreferencesModel {
  const _TripPreferencesModel({this.includeHome = false,  Map<String, bool> countryChoices = const <String, bool>{}, this.confirmedHome, this.homeRejected = false}): _countryChoices = countryChoices;
  factory _TripPreferencesModel.fromJson(Map<String, dynamic> json) => _$TripPreferencesModelFromJson(json);

@override@JsonKey() final  bool includeHome;
 final  Map<String, bool> _countryChoices;
@override@JsonKey() Map<String, bool> get countryChoices {
  if (_countryChoices is EqualUnmodifiableMapView) return _countryChoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countryChoices);
}

@override final  GeoPointModel? confirmedHome;
@override@JsonKey() final  bool homeRejected;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripPreferencesModel&&(identical(other.includeHome, includeHome) || other.includeHome == includeHome)&&const DeepCollectionEquality().equals(other.countryChoices, _countryChoices)&&(identical(other.confirmedHome, confirmedHome) || other.confirmedHome == confirmedHome)&&(identical(other.homeRejected, homeRejected) || other.homeRejected == homeRejected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,includeHome,const DeepCollectionEquality().hash(_countryChoices),confirmedHome,homeRejected);
}

@override
String toString() {
    return 'TripPreferencesModel(includeHome: $includeHome, countryChoices: $countryChoices, confirmedHome: $confirmedHome, homeRejected: $homeRejected)';
}


}

/// @nodoc
abstract mixin class _$TripPreferencesModelCopyWith<$Res> implements $TripPreferencesModelCopyWith<$Res> {
  factory _$TripPreferencesModelCopyWith(_TripPreferencesModel value, $Res Function(_TripPreferencesModel) _then) = __$TripPreferencesModelCopyWithImpl;
@override @useResult
$Res call({
 bool includeHome, Map<String, bool> countryChoices, GeoPointModel? confirmedHome, bool homeRejected
});


@override $GeoPointModelCopyWith<$Res>? get confirmedHome;

}
/// @nodoc
class __$TripPreferencesModelCopyWithImpl<$Res>
    implements _$TripPreferencesModelCopyWith<$Res> {
  __$TripPreferencesModelCopyWithImpl(this._self, this._then);

  final _TripPreferencesModel _self;
  final $Res Function(_TripPreferencesModel) _then;

/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? includeHome = null,Object? countryChoices = null,Object? confirmedHome = freezed,Object? homeRejected = null,}) {
  return _then(_TripPreferencesModel(
includeHome: null == includeHome ? _self.includeHome : includeHome // ignore: cast_nullable_to_non_nullable
as bool,countryChoices: null == countryChoices ? _self._countryChoices : countryChoices // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,confirmedHome: freezed == confirmedHome ? _self.confirmedHome : confirmedHome // ignore: cast_nullable_to_non_nullable
as GeoPointModel?,homeRejected: null == homeRejected ? _self.homeRejected : homeRejected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TripPreferencesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointModelCopyWith<$Res>? get confirmedHome {
    if (_self.confirmedHome == null) {
    return null;
  }

  return $GeoPointModelCopyWith<$Res>(_self.confirmedHome!, (value) {
    return _then(_self.copyWith(confirmedHome: value));
  });
}
}

// dart format on
