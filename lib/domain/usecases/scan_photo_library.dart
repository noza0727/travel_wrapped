import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/library_photo.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/confirmed_home_lookup.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Reads every photo's date and GPS, finds home (or takes the one the user
/// confirmed), groups the rest by country and saves the result. Emits a
/// progress snapshot after each page of photos.
class ScanPhotoLibraryUseCase implements StreamUseCase<LibraryScan, NoParams> {
  /// Creates the use case.
  const ScanPhotoLibraryUseCase(
    this._photos,
    this._countries,
    this._scans,
    this._preferences,
  );

  final PhotoRepository _photos;
  final CountryRepository _countries;
  final ScanRepository _scans;
  final PreferencesRepository _preferences;

  @override
  Stream<Either<Failure, LibraryScan>> call(NoParams params) async* {
    final TripPreferences prefs;
    final ConfirmedHome? confirmed;
    switch (await _homeChoice()) {
      case Left(:final value):
        yield Left(value);
        return;
      case Right(:final value):
        (prefs, confirmed) = value;
    }
    final analysis = TripAnalysis();
    var unlocated = 0;
    var scanned = 0;
    var total = 0;

    LibraryScan snapshot({bool complete = false}) {
      final summary = analysis.summarize(
        confirmedHome: confirmed,
        homeRejected: prefs.homeRejected,
      );
      return LibraryScan(
        scanned: scanned,
        total: total,
        photos: analysis.photos,
        home: summary.home,
        visits: summary.visits,
        photosWithoutLocation: unlocated,
        isComplete: complete,
      );
    }

    await for (final page in _photos.readLibrary()) {
      switch (page) {
        case Left(:final value):
          yield Left(value);
          return;
        case Right(:final value):
          final located = await _locate(value.photos);
          switch (located) {
            case Left(:final value):
              yield Left(value);
              return;
            case Right(value: final found):
              found.forEach(analysis.add);
              unlocated += value.photos.length - found.length;
          }
          scanned = value.scanned;
          total = value.total;
          yield Right(snapshot());
      }
    }
    final result = snapshot(complete: true);
    final saved = await _scans.save(result);
    yield saved.map((_) => result);
  }

  Future<Either<Failure, (TripPreferences, ConfirmedHome?)>>
  _homeChoice() async {
    final prefs = await _preferences.tripPreferences();
    switch (prefs) {
      case Left(:final value):
        return Left(value);
      case Right(:final value):
        final confirmed = await ConfirmedHomeLookup(_countries)(value);
        return confirmed.map((home) => (value, home));
    }
  }

  /// Attaches a country to every photo that has GPS inside a known country.
  Future<Either<Failure, List<LocatedPhoto>>> _locate(
    List<LibraryPhoto> photos,
  ) async {
    final withGps = [
      for (final p in photos)
        if (p.location != null) p,
    ];
    if (withGps.isEmpty) return const Right([]);
    final countries = await _countries.locate([
      for (final p in withGps) p.location!,
    ]);
    return countries.map(
      (found) => [
        for (var i = 0; i < withGps.length; i++)
          if (found[i] case final Country country)
            LocatedPhoto(
              id: withGps[i].id,
              takenAt: withGps[i].takenAt,
              location: withGps[i].location!,
              country: country,
            ),
      ],
    );
  }
}
