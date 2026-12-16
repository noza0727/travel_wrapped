import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Which places the user wants in their trips, stats and share card,
/// and what they said about their home. Never leaves the device.
class TripPreferences extends Equatable {
  /// Creates preferences.
  const TripPreferences({
    this.includeHome = false,
    this.countryChoices = const {},
    this.confirmedHome,
    this.homeRejected = false,
  });

  /// Whether photos taken around home count. Off by default.
  final bool includeHome;

  /// Explicit show (`true`) / hide (`false`) per country code. Countries
  /// without a choice follow the default: shown unless it looks like a layover.
  final Map<String, bool> countryChoices;

  /// Home the user confirmed or picked on the map; replaces detection.
  final GeoPoint? confirmedHome;

  /// Whether the user said they have no home in these photos.
  final bool homeRejected;

  /// Whether the user has answered the home question either way.
  bool get homeDecided => confirmedHome != null || homeRejected;

  /// Whether [visit] should appear in trips and stats.
  bool includes(CountryVisit visit) =>
      countryChoices[visit.country.code] ?? !visit.looksLikeLayover;

  /// Returns a copy with home included or not.
  TripPreferences withHome({required bool included}) =>
      _copy(includeHome: included);

  /// Returns a copy with the country [code] shown or hidden.
  TripPreferences withCountry(String code, {required bool included}) =>
      _copy(countryChoices: {...countryChoices, code: included});

  /// Returns a copy where home is [center], confirmed by the user.
  TripPreferences withConfirmedHome(GeoPoint center) => TripPreferences(
    includeHome: includeHome,
    countryChoices: countryChoices,
    confirmedHome: center,
  );

  /// Returns a copy where the user has no home in their photos.
  TripPreferences withNoHome() => TripPreferences(
    includeHome: includeHome,
    countryChoices: countryChoices,
    homeRejected: true,
  );

  TripPreferences _copy({
    bool? includeHome,
    Map<String, bool>? countryChoices,
  }) => TripPreferences(
    includeHome: includeHome ?? this.includeHome,
    countryChoices: countryChoices ?? this.countryChoices,
    confirmedHome: confirmedHome,
    homeRejected: homeRejected,
  );

  @override
  List<Object?> get props => [
    includeHome,
    countryChoices,
    confirmedHome,
    homeRejected,
  ];
}
