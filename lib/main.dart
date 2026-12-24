import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/di/injection.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/core/router/app_router.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const TravelWrappedApp());
}

/// Root widget: theme and router.
class TravelWrappedApp extends StatelessWidget {
  const TravelWrappedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.light,
      // Not AppLocalizations.localizationsDelegates: that list has the
      // delegates of Flutter's old Material library, not of material_ui.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: appRouter,
    );
  }
}
