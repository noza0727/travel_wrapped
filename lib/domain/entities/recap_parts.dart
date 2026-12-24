import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';

/// When someone takes most of their trip photos, by local time of day.
enum PhotoPersonality {
  /// Mostly 5–10 am.
  earlyBird,

  /// Mostly 10 am – 4 pm.
  explorer,

  /// Mostly 4–8 pm.
  sunsetChaser,

  /// Mostly 8 pm – 5 am.
  nightOwl;

  /// The personality of someone whose busiest photo hour is [hour]
  /// (0–23, local time).
  static PhotoPersonality at(int hour) => switch (hour) {
    >= 5 && < 10 => earlyBird,
    >= 10 && < 16 => explorer,
    >= 16 && < 20 => sunsetChaser,
    _ => nightOwl,
  };
}

/// One place in a recap, all visits added up.
class RecapCity extends Equatable {
  /// Creates a recap city.
  const RecapCity({
    required this.name,
    required this.country,
    required this.dayCount,
    required this.photoCount,
    required this.photoId,
    required this.location,
  });

  /// City name, or the country name while no city name is known.
  final String name;
  final Country country;

  /// Days with photos here, over every visit.
  final int dayCount;

  /// Photos taken here, over every visit.
  final int photoCount;

  /// Gallery asset ID of the photo that stands for this city.
  final String photoId;

  /// Centre of the visit with the most photos, for lighting it on a globe.
  final GeoPoint location;

  @override
  List<Object?> get props => [
    name,
    country,
    dayCount,
    photoCount,
    photoId,
    location,
  ];
}

/// The longest trip, ready to draw: its route never includes home.
class RecapTrip extends Equatable {
  /// Creates a recap trip.
  const RecapTrip({required this.journey, required this.placeNames});

  /// The trip without its departure leg, so its route starts at the first
  /// stop, never at home.
  final Journey journey;

  /// Names of its places in visit order, repeats in a row removed.
  final List<String> placeNames;

  @override
  List<Object?> get props => [journey, placeNames];
}

/// The day with the most trip photos.
class RecapDay extends Equatable {
  /// Creates a recap day.
  const RecapDay({
    required this.date,
    required this.photoCount,
    required this.place,
    required this.country,
    required this.photoIds,
  });

  final DateTime date;
  final int photoCount;

  /// Where most of that day's photos were taken.
  final String place;
  final Country country;

  /// A few of that day's photos, spread over the day.
  final List<String> photoIds;

  @override
  List<Object?> get props => [date, photoCount, place, country, photoIds];
}
