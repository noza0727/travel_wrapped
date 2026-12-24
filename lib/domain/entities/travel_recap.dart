import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/recap_parts.dart';

export 'package:travel_wrapped/domain/entities/recap_parts.dart';

/// The numbers behind the "Wrapped" recap of every trip so far. Built only
/// from trips away from home, so home is never counted, named or drawn.
class TravelRecap extends Equatable {
  /// Creates a recap.
  const TravelRecap({
    required this.dayCount,
    required this.tripCount,
    required this.photoCount,
    required this.distanceKm,
    required this.flightCount,
    required this.roadCount,
    required this.countries,
    required this.cities,
    required this.featuredCities,
    required this.favorite,
    required this.biggestTrip,
    required this.busiestDay,
    required this.hourCounts,
    required this.highlightPhotoIds,
    required this.wallPhotoIds,
    required this.firstYear,
  });

  /// A recap with no trips in it.
  static const empty = TravelRecap(
    dayCount: 0,
    tripCount: 0,
    photoCount: 0,
    distanceKm: 0,
    flightCount: 0,
    roadCount: 0,
    countries: [],
    cities: [],
    featuredCities: [],
    favorite: null,
    biggestTrip: null,
    busiestDay: null,
    hourCounts: [],
    highlightPhotoIds: [],
    wallPhotoIds: [],
    firstYear: null,
  );

  /// Earth's circumference, for "x times around the Earth".
  static const earthKm = 40075.0;

  /// Calendar days spent on trips.
  final int dayCount;
  final int tripCount;

  /// Photos taken on trips.
  final int photoCount;

  /// Length of every trip's route.
  final double distanceKm;

  /// Legs long enough to be flights, and the shorter ones.
  final int flightCount;
  final int roadCount;

  /// Countries visited, in the order first visited.
  final List<Country> countries;

  /// Distinct places visited, in the order first visited.
  final List<RecapCity> cities;

  /// The cities to show off: the top city of each country in turn, so
  /// one long trip never fills the slide with a single country.
  final List<RecapCity> featuredCities;

  /// The city with the most days, if any.
  final RecapCity? favorite;

  /// The trip with the most days, if any.
  final RecapTrip? biggestTrip;

  /// The day with the most trip photos, if any.
  final RecapDay? busiestDay;

  /// Trip photos per local hour of the day (24 counts, midnight first);
  /// empty without photos.
  final List<int> hourCounts;

  /// Gallery asset IDs of photos to decorate slides with, best first.
  final List<String> highlightPhotoIds;

  /// Gallery asset IDs for the photo wall, spread over all trips.
  final List<String> wallPhotoIds;

  /// Year of the first trip.
  final int? firstYear;

  /// Whether there is nothing to recap.
  bool get isEmpty => dayCount == 0;

  /// Photos per day on the road, rounded.
  int get photosPerDay => dayCount == 0 ? 0 : (photoCount / dayCount).round();

  /// How many times the trips would go around the Earth.
  double get earthLaps => distanceKm / earthKm;

  /// The middle of the busiest three hours in a row (so one odd hour
  /// doesn't win), if there are photos.
  int? get peakHour {
    if (hourCounts.every((c) => c == 0)) return null;
    int window(int h) =>
        hourCounts[(h + 23) % 24] + hourCounts[h] + hourCounts[(h + 1) % 24];
    var best = 0;
    for (var h = 1; h < hourCounts.length; h++) {
      final (w, b) = (window(h), window(best));
      if (w > b || (w == b && hourCounts[h] > hourCounts[best])) best = h;
    }
    return best;
  }

  /// When most trip photos were taken, if there are any.
  PhotoPersonality? get personality {
    final peak = peakHour;
    return peak == null ? null : PhotoPersonality.at(peak);
  }

  @override
  List<Object?> get props => [
    dayCount,
    tripCount,
    photoCount,
    distanceKm,
    flightCount,
    roadCount,
    countries,
    cities,
    featuredCities,
    favorite,
    biggestTrip,
    busiestDay,
    hourCounts,
    highlightPhotoIds,
    wallPhotoIds,
    firstYear,
  ];
}
