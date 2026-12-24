import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';

import '../helpers/journey_fixtures.dart' hide ru;
import '../helpers/l10n.dart';

Journey _trip(List<Country> countries) => Journey(
  id: 'j',
  startedAt: DateTime(2025),
  endedAt: DateTime(2025),
  stops: const [],
  legs: const [],
  distanceKm: 0,
  countries: countries,
);

void main() {
  test('trip titles: 1, 2, 3 and 4+ countries', () {
    expect(_trip([th]).titleIn(en), 'Thailand');
    expect(_trip([ge, am]).titleIn(en), 'Georgia & Armenia');
    expect(_trip([th, my, id]).titleIn(en), 'Thailand, Malaysia & Indonesia');
    expect(_trip([th, my, id, kr]).titleIn(en), 'Thailand, Malaysia and more');

    expect(_trip([ge, am]).titleIn(ru), 'Грузия и Армения');
    expect(_trip([th, my, id]).titleIn(ru), 'Таиланд, Малайзия и Индонезия');
    expect(_trip([th, my, id, kr]).titleIn(ru), 'Таиланд, Малайзия и другие');
  });

  test('every country in the borders file has a Russian name', () {
    final rows = jsonDecode(
      File('assets/geo/countries.json').readAsStringSync(),
    ) as List<dynamic>;
    final cyrillic = RegExp('[а-яё]', caseSensitive: false);
    for (final row in rows.cast<Map<String, dynamic>>()) {
      final country = Country(
        code: row['c'] as String,
        name: row['n'] as String,
      );
      expect(country.nameIn(en), country.name);
      expect(country.nameIn(ru), matches(cyrillic), reason: country.code);
    }
  });

  test('map names: Russian where known, else English', () {
    MapLabel city(String? nameRu) => MapLabel(
      name: 'Hua Hin',
      nameRu: nameRu,
      point: const GeoPoint(12.57, 99.96),
      minZoom: 6,
      kind: MapLabelKind.city,
    );
    expect(city('Хуахин').nameIn(ru), 'Хуахин');
    expect(city('Хуахин').nameIn(en), 'Hua Hin');
    expect(city(null).nameIn(ru), 'Hua Hin');
  });

  test('both ARB files hold the same texts', () {
    Set<String> keys(String language) {
      final file = File('lib/core/l10n/app_$language.arb');
      final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      return {
        for (final key in arb.keys)
          if (!key.startsWith('@')) key,
      };
    }

    expect(keys('ru'), keys('en'));
  });
}
