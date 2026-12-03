import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// A gallery photo with GPS that falls inside (or near) a known country.
class LocatedPhoto extends Equatable {
  /// Creates a located photo reference.
  const LocatedPhoto({
    required this.id,
    required this.takenAt,
    required this.location,
    required this.country,
  });

  /// Gallery asset ID.
  final String id;
  final DateTime takenAt;
  final GeoPoint location;
  final Country country;

  @override
  List<Object?> get props => [id, takenAt, location, country];
}
