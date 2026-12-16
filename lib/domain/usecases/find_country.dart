import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the country at a point, or `null` in open sea. Fully offline.
class FindCountryUseCase implements UseCase<Country?, GeoPoint> {
  /// Creates the use case.
  const FindCountryUseCase(this._countries);

  final CountryRepository _countries;

  @override
  Future<Either<Failure, Country?>> call(GeoPoint params) async =>
      (await _countries.locate([params])).map((found) => found.firstOrNull);
}
