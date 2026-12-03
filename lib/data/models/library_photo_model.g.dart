// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryPhotoModel _$LibraryPhotoModelFromJson(Map<String, dynamic> json) =>
    _LibraryPhotoModel(
      id: json['id'] as String,
      takenAtMs: (json['takenAtMs'] as num).toInt(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LibraryPhotoModelToJson(_LibraryPhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'takenAtMs': instance.takenAtMs,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
