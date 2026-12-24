import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

/// A country's name in the app's language.
extension LocalizedCountry on Country {
  String nameIn(AppLocalizations l10n) => _countryName(l10n, code, name);
}

/// A trip's title in the app's language.
extension LocalizedJourney on Journey {
  /// "Thailand", "Georgia & Armenia", "Thailand, Malaysia & Indonesia" or
  /// "Japan, Korea and more". Never contains numbers.
  String titleIn(AppLocalizations l10n) =>
      switch ([for (final c in countries) c.nameIn(l10n)]) {
        [] => '',
        [final one] => one,
        [final a, final b] => l10n.tripTitleTwo(a, b),
        [final a, final b, final c] => l10n.tripTitleThree(a, b, c),
        [final a, final b, ...] => l10n.tripTitleMore(a, b),
      };
}

/// A base map name in the app's language.
extension LocalizedMapLabel on MapLabel {
  String nameIn(AppLocalizations l10n) => switch (countryCode) {
    final code? => _countryName(l10n, code, name),
    null => l10n.localeName == 'ru' ? nameRu ?? name : name,
  };
}

/// What went wrong, in words for the user. The technical
/// [Failure.message] is for developers and never shown.
extension LocalizedFailure on Failure {
  String text(AppLocalizations l10n) => switch (this) {
    PhotoLibraryFailure() => l10n.errorPhotoLibrary,
    GeoDataFailure() => l10n.errorMapData,
    CacheFailure() => l10n.errorTrips,
    NoCountryPhotosFailure() => l10n.errorNoCountryPhotos,
  };
}

/// The app's own codes can have a prefix ("CN-TW"); the translations are
/// listed by the plain two letters.
String _countryName(AppLocalizations l10n, String code, String name) =>
    l10n.countryName(code.split('-').last, name);
