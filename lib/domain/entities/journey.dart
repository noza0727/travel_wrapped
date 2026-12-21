import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';

/// One trip away from home: its stops in date order and the legs between
/// them. Called a journey in code so it doesn't clash with the existing
/// country "trips"; the UI still says "trips".
class Journey extends Equatable {
  /// Creates a journey.
  const Journey({
    required this.id,
    required this.startedAt,
    required this.endedAt,
    required this.stops,
    required this.legs,
    required this.distanceKm,
    required this.countries,
    required this.title,
  });

  /// Stable ID: the gallery asset ID of the journey's first photo.
  final String id;
  final DateTime startedAt;
  final DateTime endedAt;

  /// Stops in date order.
  final List<JourneyStop> stops;

  /// The departure leg (when there is a home), then one leg between each
  /// pair of consecutive stops. Never a leg back home.
  final List<JourneyLeg> legs;

  /// Sum of [legs]; excludes the way back home.
  final double distanceKm;

  /// Distinct countries of the non-layover stops, in visit order.
  final List<Country> countries;

  /// "Thailand", "Georgia & Armenia", "Thailand, Malaysia & Indonesia" or
  /// "Japan, Korea and more". Never contains numbers.
  final String title;

  /// Stops that are real visits, not layovers; a journey made only of
  /// layovers keeps all of them.
  List<JourneyStop> get places {
    final real = [
      for (final s in stops)
        if (!s.looksLikeLayover) s,
    ];
    return real.isEmpty ? stops : real;
  }

  /// A copy with [stops] in place of this journey's stops.
  Journey withStops(List<JourneyStop> stops) => Journey(
    id: id,
    startedAt: startedAt,
    endedAt: endedAt,
    stops: stops,
    legs: legs,
    distanceKm: distanceKm,
    countries: countries,
    title: title,
  );

  /// Number of [places].
  int get placeCount => places.length;

  /// Calendar days from the first photo to the last, both included.
  int get dayCount =>
      DateTime.utc(endedAt.year, endedAt.month, endedAt.day)
          .difference(
            DateTime.utc(startedAt.year, startedAt.month, startedAt.day),
          )
          .inDays +
      1;

  /// Builds a title from [countries], following the rules on [title].
  static String titleFor(List<Country> countries) {
    final names = [for (final c in countries) c.name];
    return switch (names) {
      [] => '',
      [final one] => one,
      [final a, final b] => '$a & $b',
      [final a, final b, final c] => '$a, $b & $c',
      [final a, final b, ...] => '$a, $b and more',
    };
  }

  @override
  List<Object?> get props => [
    id,
    startedAt,
    endedAt,
    stops,
    legs,
    distanceKm,
    countries,
    title,
  ];
}
