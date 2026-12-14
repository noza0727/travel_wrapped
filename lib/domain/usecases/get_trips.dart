import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the country visits the user chose to keep, longest stay first,
/// with any cover photo the user picked.
class GetTripsUseCase implements UseCase<List<CountryVisit>, NoParams> {
  /// Creates the use case.
  const GetTripsUseCase(this._scans, this._preferences, this._edits);

  final ScanRepository _scans;
  final PreferencesRepository _preferences;
  final StoryEditsRepository _edits;

  @override
  Future<Either<Failure, List<CountryVisit>>> call(NoParams params) async {
    final scan = await _scans.latest();
    final preferences = await _preferences.tripPreferences();
    final edits = await _edits.all();
    return scan.flatMap(
      (s) => preferences.flatMap(
        (p) => edits.map(
          (e) => [
            for (final v in s.visits)
              if (p.includes(v)) _withChosenCover(v, e[v.country.code]),
          ]..sort(CountryVisit.byLongestStay),
        ),
      ),
    );
  }

  static CountryVisit _withChosenCover(CountryVisit visit, StoryEdits? edits) {
    final cover = edits?.coverPhotoId;
    return cover == null ? visit : visit.withCover(cover);
  }
}
