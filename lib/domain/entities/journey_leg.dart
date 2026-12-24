import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// How a leg was most likely travelled, judged by its length.
enum LegKind {
  /// Short enough to drive, ride or take a train.
  road,

  /// Long enough that it was probably a flight.
  flight,
}

/// One move on a journey's route, from one point to the next.
class JourneyLeg extends Equatable {
  /// Creates a leg.
  const JourneyLeg({
    required this.from,
    required this.to,
    required this.distanceKm,
    required this.kind,
    required this.isDeparture,
  });

  /// Where the leg starts. For the departure leg this is home: it may be
  /// marked on the user's own map, but never named, shared or put on the
  /// Share card.
  final GeoPoint from;

  /// Where the leg ends.
  final GeoPoint to;

  /// Great-circle length of the leg.
  final double distanceKm;

  /// Road or flight.
  final LegKind kind;

  /// Whether this is the first leg, the one that leaves home.
  final bool isDeparture;

  @override
  List<Object?> get props => [from, to, distanceKm, kind, isDeparture];
}
