// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo_point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeoPointModel _$GeoPointModelFromJson(Map<String, dynamic> json) =>
    _GeoPointModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$GeoPointModelToJson(_GeoPointModel instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
