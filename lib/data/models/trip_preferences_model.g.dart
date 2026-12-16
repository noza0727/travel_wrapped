// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_preferences_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripPreferencesModel _$TripPreferencesModelFromJson(
  Map<String, dynamic> json,
) => _TripPreferencesModel(
  includeHome: json['includeHome'] as bool? ?? false,
  countryChoices:
      (json['countryChoices'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as bool),
      ) ??
      const <String, bool>{},
  confirmedHome: json['confirmedHome'] == null
      ? null
      : GeoPointModel.fromJson(json['confirmedHome'] as Map<String, dynamic>),
  homeRejected: json['homeRejected'] as bool? ?? false,
);

Map<String, dynamic> _$TripPreferencesModelToJson(
  _TripPreferencesModel instance,
) => <String, dynamic>{
  'includeHome': instance.includeHome,
  'countryChoices': instance.countryChoices,
  'confirmedHome': instance.confirmedHome,
  'homeRejected': instance.homeRejected,
};
