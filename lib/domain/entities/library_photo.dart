import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// A reference to one photo in the device gallery — never the image itself.
class LibraryPhoto extends Equatable {
  /// Creates a photo reference.
  const LibraryPhoto({required this.id, required this.takenAt, this.location});

  /// Gallery asset ID.
  final String id;
  final DateTime takenAt;

  /// Where the photo was taken, or `null` if it has no GPS data.
  final GeoPoint? location;

  @override
  List<Object?> get props => [id, takenAt, location];
}
