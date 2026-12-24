import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';

void main() {
  test('runs fast to the last five, then ticks them one by one', () {
    const fastEnd = RecapSizes.countUpFastEnd;
    expect(RecapCountUp.shownAt(847, 0), 0);
    expect(RecapCountUp.shownAt(847, fastEnd), 842);

    final ticks = <double>[];
    var last = 842;
    for (var i = 0; i <= 1000; i++) {
      final t = fastEnd + (1 - fastEnd) * i / 1000;
      final shown = RecapCountUp.shownAt(847, t);
      if (shown != last) {
        expect(shown, last + 1, reason: 'one at a time');
        ticks.add(t);
        last = shown;
      }
    }
    expect(last, 847);
    expect(ticks, hasLength(5));
    for (var i = 2; i < ticks.length; i++) {
      expect(
        ticks[i] - ticks[i - 1],
        greaterThan(ticks[i - 1] - ticks[i - 2]),
        reason: 'each tick slower than the one before',
      );
    }
  });

  test('small numbers only tick', () {
    expect(RecapCountUp.shownAt(3, 0.2), 0);
    expect(RecapCountUp.shownAt(3, 1), 3);
  });

  testWidgets('keeps the final number\'s size while counting', (tester) async {
    final progress = AnimationController(vsync: const TestVSync());
    addTearDown(progress.dispose);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: RecapCountUp(value: 16502, progress: progress, style: null),
        ),
      ),
    );
    final start = tester.getSize(find.byType(RecapCountUp));

    progress.value = 0.2;
    await tester.pump();
    expect(find.text('16,502'), findsNothing);
    expect(tester.getSize(find.byType(RecapCountUp)), start);

    progress.value = 1;
    await tester.pump();
    expect(find.text('16,502'), findsOneWidget);
    expect(tester.getSize(find.byType(RecapCountUp)), start);
  });

  test('around the Earth never says 0% or a rounded-up 100%', () {
    expect(RecapStrings.aroundEarth(0.0037), contains(' 1% '));
    expect(RecapStrings.aroundEarth(0.41), contains(' 41% '));
    expect(RecapStrings.aroundEarth(0.989), contains(' 99% '));
    expect(RecapStrings.aroundEarth(0.997), contains('1.0×'));
    expect(RecapStrings.aroundEarth(2.34), contains('2.3×'));
  });
}
