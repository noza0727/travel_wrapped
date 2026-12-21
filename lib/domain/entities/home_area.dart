import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Where the user lives, detected from photos or confirmed by the user.
/// Never leaves the device.
class HomeArea extends Equatable {
  /// Creates a home area.
  const HomeArea({
    required this.center,
    required this.country,
    required this.photoCount,
    required this.coverPhotoId,
  });

  final GeoPoint center;
  final Country country;

  /// Photos taken within [TripRules.homeRadiusKm] of [center].
  final int photoCount;

  /// Gallery asset ID of one photo taken at home; `null` when a home
  /// picked on the map has no photos around it.
  final String? coverPhotoId;

  @override
  List<Object?> get props => [center, country, photoCount, coverPhotoId];
}
