import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Finds which country a coordinate is in, fully offline.
abstract class CountryRepository {
  /// Returns the country for each of [points], or `null` where none matches.
  Future<Either<Failure, List<Country?>>> locate(List<GeoPoint> points);

  /// Returns every country's borders, for drawing maps.
  Future<Either<Failure, List<CountryOutline>>> outlines();
}
