import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the country visits the user chose to keep, longest stay first.
class GetTripsUseCase implements UseCase<List<CountryVisit>, NoParams> {
  /// Creates the use case.
  const GetTripsUseCase(this._scans, this._preferences);

  final ScanRepository _scans;
  final PreferencesRepository _preferences;

  @override
  Future<Either<Failure, List<CountryVisit>>> call(NoParams params) async {
    final scan = await _scans.latest();
    final preferences = await _preferences.tripPreferences();
    return scan.flatMap(
      (s) => preferences.map(
        (p) =>
            s.visits.where(p.includes).toList()
              ..sort(CountryVisit.byLongestStay),
      ),
    );
  }
}
