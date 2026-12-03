import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';

/// Which places the user wants in their trips, stats and share card.
class TripPreferences extends Equatable {
  /// Creates preferences.
  const TripPreferences({
    this.includeHome = false,
    this.countryChoices = const {},
  });

  /// Whether photos taken around home count. Off by default.
  final bool includeHome;

  /// Explicit show (`true`) / hide (`false`) per country code. Countries
  /// without a choice follow the default: shown unless it looks like a layover.
  final Map<String, bool> countryChoices;

  /// Whether [visit] should appear in trips and stats.
  bool includes(CountryVisit visit) =>
      countryChoices[visit.country.code] ?? !visit.looksLikeLayover;

  /// Returns a copy with home included or not.
  TripPreferences withHome({required bool included}) =>
      TripPreferences(includeHome: included, countryChoices: countryChoices);

  /// Returns a copy with the country [code] shown or hidden.
  TripPreferences withCountry(String code, {required bool included}) =>
      TripPreferences(
        includeHome: includeHome,
        countryChoices: {...countryChoices, code: included},
      );

  @override
  List<Object?> get props => [includeHome, countryChoices];
}
