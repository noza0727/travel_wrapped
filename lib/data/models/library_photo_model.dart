import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_photo.dart';

part 'library_photo_model.freezed.dart';
part 'library_photo_model.g.dart';

/// Date and GPS of one gallery photo, as read from the device.
@freezed
abstract class LibraryPhotoModel with _$LibraryPhotoModel {
  const factory LibraryPhotoModel({
    required String id,
    required int takenAtMs,
    double? latitude,
    double? longitude,
  }) = _LibraryPhotoModel;

  factory LibraryPhotoModel.fromJson(Map<String, dynamic> json) =>
      _$LibraryPhotoModelFromJson(json);
}

/// Converts a [LibraryPhotoModel] into a domain [LibraryPhoto].
extension LibraryPhotoModelMapper on LibraryPhotoModel {
  LibraryPhoto toEntity() {
    final lat = latitude;
    final lon = longitude;
    return LibraryPhoto(
      id: id,
      takenAt: DateTime.fromMillisecondsSinceEpoch(takenAtMs),
      location: lat == null || lon == null ? null : GeoPoint(lat, lon),
    );
  }
}
