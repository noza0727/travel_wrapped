import 'package:travel_wrapped/core/l10n/app_localizations.dart';

/// One-off messages cubits ask the page to show in a snackbar. Cubits
/// don't know the language, so the page turns them into text.
enum AppNotice {
  saveFailed,
  tripsNotLoaded,
  pinPhotoSet,
  pinPhotoAutomatic,
  pinPhotoSaveFailed;

  /// The message in the app's language.
  String text(AppLocalizations l10n) => switch (this) {
    saveFailed => l10n.saveFailed,
    tripsNotLoaded => l10n.errorTrips,
    pinPhotoSet => l10n.pinPhotoSet,
    pinPhotoAutomatic => l10n.pinPhotoAutomatic,
    pinPhotoSaveFailed => l10n.pinPhotoSaveFailed,
  };
}
