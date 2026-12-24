import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/confirmed_home_lookup.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// What the user said about their home.
sealed class HomeChoice extends Equatable {
  const HomeChoice();
}

/// Home is at [center]: the detected one, or a point picked on the map.
class HomeAt extends HomeChoice {
  /// Creates the choice.
  const HomeAt(this.center);

  final GeoPoint center;

  @override
  List<Object?> get props => [center];
}

/// The user doesn't live anywhere in these photos.
class NoHome extends HomeChoice {
  /// Creates the choice.
  const NoHome();

  @override
  List<Object?> get props => [];
}

/// Saves the user's home choice on the device and re-sorts the latest scan
/// into home and visits with it. Returns the updated scan.
class ChooseHomeUseCase implements UseCase<LibraryScan, HomeChoice> {
  /// Creates the use case.
  const ChooseHomeUseCase(this._preferences, this._scans, this._countries);

  final PreferencesRepository _preferences;
  final ScanRepository _scans;
  final CountryRepository _countries;

  @override
  Future<Either<Failure, LibraryScan>> call(HomeChoice params) async {
    final TripPreferences next;
    switch (await _preferences.tripPreferences()) {
      case Left(:final value):
        return Left(value);
      case Right(:final value):
        next = switch (params) {
          HomeAt(:final center) => value.withConfirmedHome(center),
          NoHome() => value.withNoHome(),
        };
    }
    final ConfirmedHome? confirmed;
    switch (await ConfirmedHomeLookup(_countries)(next)) {
      case Left(:final value):
        return Left(value);
      case Right(:final value):
        confirmed = value;
    }
    final LibraryScan latest;
    switch (await _scans.latest()) {
      case Left(:final value):
        return Left(value);
      case Right(:final value):
        latest = value;
    }
    if (await _preferences.saveTripPreferences(next) case Left(:final value)) {
      return Left(value);
    }
    final updated = _resummarize(
      latest,
      confirmed,
      rejected: next.homeRejected,
    );
    final stored = await _scans.save(updated);
    return stored.map((_) => updated);
  }

  static LibraryScan _resummarize(
    LibraryScan scan,
    ConfirmedHome? confirmed, {
    required bool rejected,
  }) {
    final analysis = TripAnalysis();
    scan.photos.forEach(analysis.add);
    final summary = analysis.summarize(
      confirmedHome: confirmed,
      homeRejected: rejected,
    );
    return scan.withSummary(home: summary.home, visits: summary.visits);
  }
}
