import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/country_album.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';

import '../fakes/fake_repositories.dart';

const _bali = Country(code: 'ID', name: 'Indonesia');
const _thai = Country(code: 'TH', name: 'Thailand');
const _away = GeoPoint(-8.5, 115.3);
const _homeSpot = GeoPoint(13.7, 100.5);

LocatedPhoto _photo(
  String id,
  DateTime at, {
  Country country = _bali,
  GeoPoint location = _away,
}) => LocatedPhoto(id: id, takenAt: at, location: location, country: country);

Future<CountryAlbum> _album(
  List<LocatedPhoto> photos, {
  HomeArea? home,
  String code = 'ID',
  StoryEdits? edits,
  List<CountryVisit> visits = const [],
}) async {
  final scans = FakeScanRepository()
    ..saved = LibraryScan(
      scanned: photos.length,
      total: photos.length,
      photos: photos,
      home: home,
      visits: visits,
      photosWithoutLocation: 0,
      isComplete: true,
    );
  final stored = FakeStoryEditsRepository();
  if (edits != null) stored.stored[code] = edits;
  final result = await GetCountryAlbumUseCase(scans, stored)(
    CountryCodeParams(code),
  );
  return result.match((f) => fail(f.message), (a) => a);
}

Future<List<String>> _storyIds(
  List<LocatedPhoto> photos, {
  HomeArea? home,
  String code = 'ID',
  StoryEdits? edits,
}) async {
  final album = await _album(photos, home: home, code: code, edits: edits);
  return [for (final m in album.story) m.photoId];
}

void main() {
  test('only this country, oldest first', () async {
    final ids = await _storyIds([
      _photo('b', DateTime(2026, 3, 2)),
      _photo('t', DateTime(2026, 3, 1), country: _thai),
      _photo('a', DateTime(2026, 3, 1)),
    ]);
    expect(ids, ['a', 'b']);
  });

  test('leaves out photos taken around home', () async {
    const home = HomeArea(
      center: _homeSpot,
      country: _thai,
      photoCount: 1,
      coverPhotoId: 'h',
    );
    final ids = await _storyIds(
      [
        _photo('h', DateTime(2026, 1, 1), country: _thai, location: _homeSpot),
        _photo(
          'trip',
          DateTime(2026, 2, 1),
          country: _thai,
          location: const GeoPoint(8.0, 98.9),
        ),
      ],
      home: home,
      code: 'TH',
    );
    expect(ids, ['trip']);
  });

  test('one photo per day, spread over a long trip', () async {
    final photos = [
      for (var d = 1; d <= 30; d++)
        for (var h = 9; h <= 11; h++) _photo('$d-$h', DateTime(2026, 3, d, h)),
    ];
    final ids = await _storyIds(photos);
    expect(ids, hasLength(GetCountryAlbumUseCase.maxMoments));
    expect(ids.first, '1-10');
    expect(ids.last, '30-10');
    expect({for (final id in ids) id.split('-').first}, hasLength(ids.length));
  });

  test('a short trip with many photos still gives a full story', () async {
    final photos = [
      for (var m = 0; m < 50; m++) _photo('$m', DateTime(2026, 3, 1, 8, m)),
    ];
    final ids = await _storyIds(photos);
    expect(ids, hasLength(GetCountryAlbumUseCase.maxMoments));
    expect(ids.first, '0');
    expect(ids.last, '49');
  });

  test('fails when the country has no photos', () async {
    final scans = FakeScanRepository()
      ..saved = const LibraryScan(
        scanned: 0,
        total: 0,
        photos: [],
        home: null,
        visits: [],
        photosWithoutLocation: 0,
        isComplete: true,
      );
    final result = await GetCountryAlbumUseCase(
      scans,
      FakeStoryEditsRepository(),
    )(const CountryCodeParams('ID'));
    expect(result.isLeft(), isTrue);
  });

  final trip = [
    for (var d = 1; d <= 4; d++) _photo('d$d', DateTime(2026, 3, d)),
  ];

  test('uses the chosen story photos in date order', () async {
    final ids = await _storyIds(
      trip,
      edits: const StoryEdits(photoIds: ['d4', 'd2']),
    );
    expect(ids, ['d2', 'd4']);
  });

  test('skips chosen photos that are gone; none left → automatic', () async {
    expect(
      await _storyIds(trip, edits: const StoryEdits(photoIds: ['x', 'd3'])),
      ['d3'],
    );
    expect(await _storyIds(trip, edits: const StoryEdits(photoIds: ['x'])), [
      'd1',
      'd2',
      'd3',
      'd4',
    ]);
  });

  test('cover: chosen, else the scan cover, else first story photo', () async {
    final visit = CountryVisit(
      country: _bali,
      photoCount: 4,
      dayCount: 4,
      firstTakenAt: DateTime(2026, 3, 1),
      lastTakenAt: DateTime(2026, 3, 4),
      coverPhotoId: 'd3',
    );
    expect(
      (await _album(
        trip,
        visits: [visit],
        edits: const StoryEdits(coverPhotoId: 'd2'),
      )).coverPhotoId,
      'd2',
    );
    expect((await _album(trip, visits: [visit])).coverPhotoId, 'd3');
    expect((await _album(trip)).coverPhotoId, 'd1');
  });
}
