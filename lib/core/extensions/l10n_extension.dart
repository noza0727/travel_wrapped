import 'package:flutter/widgets.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';

/// Short access to the app's translated texts: `context.l10n.retry`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
