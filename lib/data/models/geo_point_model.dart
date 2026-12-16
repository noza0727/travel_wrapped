import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

part 'geo_point_model.freezed.dart';
part 'geo_point_model.g.dart';

/// Stored form of a [GeoPoint].
@freezed
abstract class GeoPointModel with _$GeoPointModel {
  const factory GeoPointModel({
    required double latitude,
    required double longitude,
  }) = _GeoPointModel;

  factory GeoPointModel.fromJson(Map<String, dynamic> json) =>
      _$GeoPointModelFromJson(json);

  /// Builds the stored form of [point].
  factory GeoPointModel.fromEntity(GeoPoint point) =>
      GeoPointModel(latitude: point.latitude, longitude: point.longitude);
}

/// Converts a [GeoPointModel] into a domain [GeoPoint].
extension GeoPointModelMapper on GeoPointModel {
  GeoPoint toEntity() => GeoPoint(latitude, longitude);
}
