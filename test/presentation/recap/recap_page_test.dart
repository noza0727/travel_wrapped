import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/pages/recap_page.dart';

import '../../helpers/layout_harness.dart';
import '../../helpers/recap_fixtures.dart';

const _slide = Duration(milliseconds: RecapSizes.slideMs);

/// Long enough for the page to slide in, well short of one slide.
const _opening = Duration(milliseconds: 1000);

/// Home with a button that opens the recap on top.
Future<void> _openRecap(WidgetTester tester, TravelRecap recap) async {
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.light(),
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, _) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => context.push('/recap'),
                  child: const Text('home'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/recap',
            builder: (_, _) => BlocProvider(
              create: (_) => recapCubit(recap),
              child: const RecapPage(),
            ),
          ),
        ],
      ),
    ),
  );
  await tester.tap(find.text('home'));
  // Not pumpAndSettle: that would play the whole recap.
  await _wait(tester, _opening);
}

/// Waits [d] in small steps so timers and transitions run.
Future<void> _wait(WidgetTester tester, Duration d) async {
  for (var t = Duration.zero; t < d; t += const Duration(milliseconds: 100)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('plays every slide, then waits on the last one', (tester) async {
    await _openRecap(tester, bigRecap);
    final markers = [
      RecapStrings.title,
      RecapStrings.onYourMap,
      RecapStrings.travelled,
      RecapStrings.inCountries(20),
      RecapStrings.biggestTrip,
      RecapStrings.perDay(80),
      RecapStrings.busiestDay,
      RecapStrings.personalityTitle,
      RecapStrings.fave,
      RecapStrings.share,
    ];
    // Check in the middle of each slide: frames add a little to each.
    await _wait(tester, _slide ~/ 2);
    for (final (i, marker) in markers.indexed) {
      if (i > 0) await _wait(tester, _slide);
      expect(find.text(marker), findsOneWidget, reason: 'slide $i');
    }

    await _wait(tester, _slide * 2);
    expect(find.text(RecapStrings.share), findsOneWidget);
  });

  testWidgets('taps step forward and back', (tester) async {
    await _openRecap(tester, bigRecap);
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;

    await tester.tapAt(Offset(size.width * 0.8, size.height / 2));
    await tester.pump();
    expect(find.text(RecapStrings.onYourMap), findsOneWidget);

    await tester.tapAt(Offset(size.width * 0.1, size.height / 2));
    await tester.pump();
    expect(find.text(RecapStrings.title), findsOneWidget);
  });

  testWidgets('"Back to my trips" closes the recap', (tester) async {
    await _openRecap(tester, bigRecap);
    await _wait(tester, _slide * 9.5);

    await tester.tap(find.text(RecapStrings.back));
    await tester.pumpAndSettle();

    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('no trips shows a message and a way back', (tester) async {
    await _openRecap(tester, TravelRecap.empty);

    expect(find.text(RecapStrings.empty), findsOneWidget);
    await tester.tap(find.text(RecapStrings.back));
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
  });
}
