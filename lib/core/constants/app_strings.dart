/// Texts that are the same in every language: the app's name and emoji.
///
/// Everything else the user reads is translated and lives in
/// `lib/core/l10n/app_en.arb` and `app_ru.arb`; use `context.l10n`.
class AppStrings {
  AppStrings._();

  static const appName = 'Travel Wrapped';

  // Emoji
  static const loadingSearchEmoji = '🔍';
  static const loadingDoneEmoji = '🎉';
  static const tabTripsEmoji = '🌍';
  static const tabMapEmoji = '🗺️';
  static const tabDaysEmoji = '📸';
  static const errorEmoji = '🤔';
  static const emptyEmoji = '🧳';
  static const pinEmoji = '📍';

  // Flags
  static const flagIndonesia = '🇮🇩';
  static const flagThailand = '🇹🇭';
  static const flagMalaysia = '🇲🇾';
}
