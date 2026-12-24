import 'package:flutter/widgets.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';

/// The app's language, for code without a [BuildContext].
class AppLanguage {
  AppLanguage._();

  /// Language code of the supported language that suits the phone best,
  /// chosen the same way `MaterialApp` does; English when none fits.
  static String current() => basicLocaleListResolution(
    WidgetsBinding.instance.platformDispatcher.locales,
    AppLocalizations.supportedLocales,
  ).languageCode;
}
