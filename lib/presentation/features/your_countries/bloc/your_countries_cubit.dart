import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/save_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_state.dart';

/// Lists home and visited countries and lets the user hide or include each.
/// Every change is saved immediately.
class YourCountriesCubit extends Cubit<YourCountriesState> {
  YourCountriesCubit(
    this._getScan,
    this._getPreferences,
    this._savePreferences,
    this._thumbnail,
  ) : super(const YourCountriesState.initial());

  final GetLatestScanUseCase _getScan;
  final GetTripPreferencesUseCase _getPreferences;
  final SaveTripPreferencesUseCase _savePreferences;
  final GetPhotoThumbnailUseCase _thumbnail;

  /// Loads the latest scan and saved choices, then thumbnails.
  Future<void> load() async {
    emit(const YourCountriesState.loading());
    final scan = await _getScan(const NoParams());
    final prefs = await _getPreferences(const NoParams());
    if (isClosed) return;
    switch ((scan.toNullable(), prefs.toNullable())) {
      case (final LibraryScan s, final TripPreferences p):
        emit(
          YourCountriesState.loaded(
            home: s.home,
            visits: _sorted(s.visits),
            preferences: p,
            thumbnails: const {},
          ),
        );
        await _loadThumbnails(s);
      case _:
        final failure =
            scan.getLeft().toNullable() ?? prefs.getLeft().toNullable();
        emit(YourCountriesState.error(failure?.message ?? ''));
    }
  }

  /// Shows or hides photos taken around home.
  Future<void> toggleHome() =>
      _update((p) => p.withHome(included: !p.includeHome));

  /// Shows or hides the visit to [visit]'s country.
  Future<void> toggleCountry(CountryVisit visit) => _update(
    (p) => p.withCountry(visit.country.code, included: !p.includes(visit)),
  );

  Future<void> _update(TripPreferences Function(TripPreferences) change) async {
    final current = state;
    if (current is! YourCountriesLoaded) return;
    final next = change(current.preferences);
    emit(current.copyWith(preferences: next, notice: null));
    final saved = await _savePreferences(next);
    if (isClosed || saved.isRight()) return;
    final latest = state;
    if (latest is YourCountriesLoaded) {
      emit(
        latest.copyWith(
          preferences: current.preferences,
          notice: AppStrings.saveFailed,
        ),
      );
    }
  }

  Future<void> _loadThumbnails(LibraryScan scan) async {
    final ids = [
      ?scan.home?.coverPhotoId,
      for (final v in scan.visits) v.coverPhotoId,
    ];
    final results = await Future.wait(
      ids.map((id) => _thumbnail(PhotoIdParams(id))),
    );
    if (isClosed) return;
    final thumbs = <String, Uint8List>{
      for (var i = 0; i < ids.length; i++)
        if (results[i].toNullable() case final Uint8List bytes) ids[i]: bytes,
    };
    final latest = state;
    if (latest is YourCountriesLoaded) {
      emit(latest.copyWith(thumbnails: thumbs, notice: null));
    }
  }

  /// Longest stays first, like the design's trip list.
  static List<CountryVisit> _sorted(List<CountryVisit> visits) =>
      [...visits]..sort((a, b) {
        final byDays = b.dayCount.compareTo(a.dayCount);
        return byDays != 0 ? byDays : b.photoCount.compareTo(a.photoCount);
      });
}
