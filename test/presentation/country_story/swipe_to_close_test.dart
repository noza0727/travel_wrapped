import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/features/country_story/pages/country_story_page.dart';
import 'package:travel_wrapped/presentation/features/country_story/widgets/story_player.dart';

import '../../helpers/layout_harness.dart';
import '../../helpers/story_fixtures.dart';

const _home = 'HOME';

/// Lets transitions run for [ms] in small steps. Not pumpAndSettle: the
/// story plays on its own and would finish (and close) by itself.
Future<void> _wait(WidgetTester tester, int ms) async {
  for (var t = 0; t < ms; t += 50) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Home with the story pushed on top of it, like in the app.
Future<void> _openStory(WidgetTester tester) async {
  // Plain routes here, so closing uses Flutter's default page transition
  // (up to ~800ms) rather than the app's short fade.
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const Text(_home)),
      GoRoute(
        path: '/story',
        builder: (_, _) => BlocProvider(
          create: (_) => storyCubit()..load('ID'),
          child: const CountryStoryPage(code: 'ID'),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.light(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
  router.push('/story');
  await _wait(tester, 500);
  expect(find.byType(StoryPlayer), findsOneWidget);
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a short pull springs back and the story stays', (tester) async {
    await _openStory(tester);

    await tester.drag(find.byType(StoryPlayer), const Offset(0, 60));
    await _wait(tester, 300);

    expect(find.byType(StoryPlayer), findsOneWidget);
  });

  testWidgets('pulling down far closes the story', (tester) async {
    await _openStory(tester);

    await tester.drag(find.byType(StoryPlayer), const Offset(0, 300));
    await _wait(tester, 1000);

    expect(find.byType(StoryPlayer), findsNothing);
    expect(find.text(_home), findsOneWidget);
  });

  testWidgets('a quick downward flick closes the story', (tester) async {
    await _openStory(tester);

    await tester.fling(find.byType(StoryPlayer), const Offset(0, 80), 1500);
    await _wait(tester, 1000);

    expect(find.byType(StoryPlayer), findsNothing);
  });
}
