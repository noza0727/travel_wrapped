import 'package:equatable/equatable.dart';

/// A position on Earth in decimal degrees.
class GeoPoint extends Equatable {
  /// Creates a point from [latitude] and [longitude].
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  @override
  List<Object?> get props => [latitude, longitude];
}
