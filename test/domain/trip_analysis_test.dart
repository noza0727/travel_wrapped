import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';

const _uz = Country(code: 'UZ', name: 'Uzbekistan');
const _tr = Country(code: 'TR', name: 'Turkey');
const _qa = Country(code: 'QA', name: 'Qatar');
const _id = Country(code: 'ID', name: 'Indonesia');

const _tashkent = GeoPoint(41.31, 69.28);
const _samarkand = GeoPoint(39.65, 66.96);
const _istanbul = GeoPoint(41.01, 28.98);
const _doha = GeoPoint(25.27, 51.61);
const _ubud = GeoPoint(-8.51, 115.26);

var _n = 0;
LocatedPhoto _at(GeoPoint p, Country c, DateTime t) =>
    LocatedPhoto(id: 'p${_n++}', takenAt: t, location: p, country: c);

void main() {
  test('finds home and keeps domestic trips, trips abroad and layovers', () {
    final a = TripAnalysis();
    // Home: photos on 30 days spread over ~4 months.
    for (var d = 0; d < 30; d++) {
      a.add(
        _at(_tashkent, _uz, DateTime(2026, 1, 1).add(Duration(days: d * 4))),
      );
    }
    // Domestic trip ~270 km away, 2 days.
    a
      ..add(_at(_samarkand, _uz, DateTime(2026, 2, 10)))
      ..add(_at(_samarkand, _uz, DateTime(2026, 2, 11)))
      // Trip abroad, 3 days.
      ..add(_at(_istanbul, _tr, DateTime(2026, 3, 1)))
      ..add(_at(_istanbul, _tr, DateTime(2026, 3, 2)))
      ..add(_at(_istanbul, _tr, DateTime(2026, 3, 3, 20)))
      // Airport layover: 2 photos, 1 day.
      ..add(_at(_doha, _qa, DateTime(2026, 3, 4, 6)))
      ..add(_at(_doha, _qa, DateTime(2026, 3, 4, 7)));

    final result = a.summarize();

    expect(result.home?.country, _uz);
    expect(result.home?.photoCount, 30);
    final byCode = {for (final v in result.visits) v.country.code: v};
    expect(byCode.keys, containsAll(['UZ', 'TR', 'QA']));
    expect(byCode['UZ']!.photoCount, 2, reason: 'only Samarkand, not home');
    expect(byCode['TR']!.dayCount, 3);
    expect(byCode['TR']!.looksLikeLayover, isFalse);
    expect(byCode['QA']!.looksLikeLayover, isTrue);
  });

  test('a two-week holiday is never mistaken for home', () {
    final a = TripAnalysis();
    for (var d = 0; d < 14; d++) {
      a.add(_at(_ubud, _id, DateTime(2026, 3, 1 + d)));
    }

    final result = a.summarize();

    expect(result.home, isNull);
    expect(result.visits.single.country, _id);
    expect(result.visits.single.dayCount, 14);
  });

  test('distanceKm is the great-circle distance', () {
    expect(TripAnalysis.distanceKm(_tashkent, _samarkand), closeTo(270, 15));
  });

  group('home choice', () {
    TripAnalysis withTashkentHome() {
      final a = TripAnalysis();
      for (var d = 0; d < 30; d++) {
        a.add(
          _at(_tashkent, _uz, DateTime(2026, 1, 1).add(Duration(days: d * 4))),
        );
      }
      return a
        ..add(_at(_samarkand, _uz, DateTime(2026, 6, 1)))
        ..add(_at(_istanbul, _tr, DateTime(2026, 7, 1)));
    }

    test('a confirmed home is used instead of detection', () {
      final result = withTashkentHome().summarize(
        confirmedHome: (center: _samarkand, country: _uz),
      );

      expect(result.home?.center, _samarkand);
      expect(result.home?.photoCount, 1);
      final uz = result.visits.firstWhere((v) => v.country == _uz);
      expect(uz.photoCount, 30, reason: 'Tashkent is now a trip');
    });

    test('a confirmed home with no photos around it has no cover', () {
      final result = withTashkentHome().summarize(
        confirmedHome: (center: _doha, country: _qa),
      );

      expect(result.home?.country, _qa);
      expect(result.home?.photoCount, 0);
      expect(result.home?.coverPhotoId, isNull);
    });

    test('a rejected home means no home and every photo is a visit', () {
      final result = withTashkentHome().summarize(homeRejected: true);

      expect(result.home, isNull);
      final uz = result.visits.firstWhere((v) => v.country == _uz);
      expect(uz.photoCount, 31);
    });
  });
}
