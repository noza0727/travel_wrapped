import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';

/// Finds the country of the home the user confirmed, fully offline.
/// Shared by the use cases that summarize a scan.
class ConfirmedHomeLookup {
  /// Creates the lookup.
  const ConfirmedHomeLookup(this._countries);

  final CountryRepository _countries;

  /// The confirmed home with its country, or `null` when there is none, or
  /// when the point is in open sea (the map picker only allows land).
  Future<Either<Failure, ConfirmedHome?>> call(
    TripPreferences preferences,
  ) async {
    final center = preferences.confirmedHome;
    if (center == null) return const Right(null);
    final found = await _countries.locate([center]);
    return found.map(
      (countries) => switch (countries.firstOrNull) {
        final Country country => (center: center, country: country),
        null => null,
      },
    );
  }
}
