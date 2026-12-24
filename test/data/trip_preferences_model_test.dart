import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/data/models/trip_preferences_model.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';

TripPreferences _roundTrip(TripPreferences p) => TripPreferencesModel.fromJson(
  jsonDecode(jsonEncode(TripPreferencesModel.fromEntity(p).toJson()))
      as Map<String, dynamic>,
).toEntity();

void main() {
  test('a confirmed home survives storage', () {
    const prefs = TripPreferences(
      includeHome: true,
      countryChoices: {'QA': false},
      confirmedHome: GeoPoint(41.31, 69.28),
    );

    expect(_roundTrip(prefs), prefs);
  });

  test('a rejected home survives storage', () {
    const prefs = TripPreferences(homeRejected: true);

    expect(_roundTrip(prefs), prefs);
  });

  test('preferences saved before this change still load', () {
    final old = TripPreferencesModel.fromJson(const {
      'includeHome': true,
      'countryChoices': {'TR': true},
    }).toEntity();

    expect(old.confirmedHome, isNull);
    expect(old.homeRejected, isFalse);
    expect(old.includeHome, isTrue);
  });

  test('confirming home clears a rejection and the other way round', () {
    const home = GeoPoint(1, 2);
    final rejected = const TripPreferences().withNoHome();
    final confirmed = rejected.withConfirmedHome(home);

    expect(confirmed.homeRejected, isFalse);
    expect(confirmed.confirmedHome, home);
    expect(confirmed.withNoHome().confirmedHome, isNull);
    expect(confirmed.withHome(included: true).confirmedHome, home);
  });
}
