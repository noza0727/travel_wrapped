import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/di/injection.dart';
import 'package:travel_wrapped/core/l10n/app_language.dart';
import 'package:travel_wrapped/main.dart';

import 'helpers/l10n.dart';

void main() {
  setUpAll(configureDependencies);

  testWidgets('Welcome screen shows headline and Choose photos button', (
    tester,
  ) async {
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    expect(find.text(en.welcomeTitle), findsOneWidget);
    expect(find.text(en.welcomeCta), findsOneWidget);
  });

  testWidgets('Choose photos opens the Permission explanation', (tester) async {
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text(en.welcomeCta));
    await tester.pumpAndSettle();

    expect(find.text(en.permissionTitle), findsOneWidget);
    expect(find.text(en.privacyNote), findsOneWidget);
    expect(find.text(en.permissionCta), findsOneWidget);

    await tester.tap(find.text(en.notNow));
    await tester.pumpAndSettle();

    expect(find.text(en.welcomeTitle), findsOneWidget);
  });

  testWidgets('a phone set to Russian gets the app in Russian', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ru', 'UZ')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    expect(find.text(ru.welcomeTitle), findsOneWidget);
    expect(AppLanguage.current(), 'ru');
    // Flutter's own texts (dialogs, screen readers) follow along.
    final context = tester.element(find.text(ru.welcomeTitle));
    expect(MaterialLocalizations.of(context).closeButtonLabel, 'Закрыть');
  });

  testWidgets('any other language falls back to English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('uz')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    expect(find.text(en.welcomeTitle), findsOneWidget);
    expect(AppLanguage.current(), 'en');
  });
}
