import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_album.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Gathers one country's trip photos and picks its cover and story,
/// using the user's own choices where they made some.
///
/// Photos taken around home are left out. Without user choices, a trip
/// with many days gets one photo per day from days spread evenly over
/// it; a shorter one gets photos spread evenly over the whole trip.
class GetCountryAlbumUseCase
    implements UseCase<CountryAlbum, CountryCodeParams> {
  /// Creates the use case.
  const GetCountryAlbumUseCase(this._scans, this._edits);

  /// Longest story, in photos.
  static const maxMoments = 10;

  final ScanRepository _scans;
  final StoryEditsRepository _edits;

  @override
  Future<Either<Failure, CountryAlbum>> call(CountryCodeParams params) async {
    final scan = await _scans.latest();
    final edits = await _edits.all();
    return scan.flatMap(
      (s) => edits.flatMap(
        (e) => _build(s, params.code, e[params.code] ?? const StoryEdits()),
      ),
    );
  }

  static Either<Failure, CountryAlbum> _build(
    LibraryScan scan,
    String code,
    StoryEdits edits,
  ) {
    final photos = _awayPhotos(scan, code);
    if (photos.isEmpty) {
      return const Left(CacheFailure('No photos for this country.'));
    }
    final byId = {for (final p in photos) p.photoId: p};
    final chosen = [
      for (final id in edits.photoIds ?? const <String>[]) ?byId[id],
    ]..sort(_byDate);
    final story = chosen.isEmpty ? _pick(photos) : chosen;
    final visitCover = [
      for (final v in scan.visits)
        if (v.country.code == code) v.coverPhotoId,
    ].firstOrNull;
    final cover = [
      edits.coverPhotoId,
      visitCover,
    ].firstWhere((id) => byId.containsKey(id), orElse: () => null);
    return Right(
      CountryAlbum(
        country: scan.photos.firstWhere((p) => p.country.code == code).country,
        photos: photos,
        coverPhotoId: cover ?? story.first.photoId,
        story: story,
        edits: edits,
      ),
    );
  }

  /// The country's photos away from home, oldest first.
  static List<StoryMoment> _awayPhotos(LibraryScan scan, String code) {
    final home = scan.home;
    return [
      for (final p in scan.photos)
        if (p.country.code == code &&
            (home == null ||
                TripAnalysis.distanceKm(home.center, p.location) >
                    TripRules.current.homeRadiusKm))
          StoryMoment(photoId: p.id, takenAt: p.takenAt, location: p.location),
    ]..sort(_byDate);
  }

  static int _byDate(StoryMoment a, StoryMoment b) =>
      a.takenAt.compareTo(b.takenAt);

  static List<StoryMoment> _pick(List<StoryMoment> photos) {
    final days = <List<StoryMoment>>[];
    for (final p in photos) {
      final last = days.isEmpty ? null : days.last.last.takenAt;
      if (last != null && isSameDay(last, p.takenAt)) {
        days.last.add(p);
      } else {
        days.add([p]);
      }
    }
    if (days.length >= maxMoments) {
      return [for (final d in _spread(days)) d[d.length ~/ 2]];
    }
    return _spread(photos);
  }

  /// Up to [maxMoments] items, evenly spaced, always keeping first and last.
  static List<T> _spread<T>(List<T> items) {
    if (items.length <= maxMoments) return items;
    final step = (items.length - 1) / (maxMoments - 1);
    return [for (var i = 0; i < maxMoments; i++) items[(i * step).round()]];
  }

  /// Whether [a] and [b] fall on the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Identifies a country by its ISO code.
class CountryCodeParams extends Equatable {
  /// Creates params for [code].
  const CountryCodeParams(this.code);

  final String code;

  @override
  List<Object?> get props => [code];
}
