import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/presentation/common/story_gestures.dart';

/// Records what [StoryGestures] reports.
class _Log {
  final events = <String>[];
  bool held = false;
}

Future<_Log> _pump(WidgetTester tester) async {
  final log = _Log();
  await tester.pumpWidget(
    MaterialApp(
      home: StoryGestures(
        onPause: () => log.events.add('pause'),
        onResume: () => log.events.add('resume'),
        onForward: () => log.events.add('forward'),
        onBack: () => log.events.add('back'),
        onDismiss: () => log.events.add('dismiss'),
        builder: (_, held) {
          log.held = held;
          return const SizedBox.expand();
        },
      ),
    ),
  );
  return log;
}

void main() {
  testWidgets('holding pauses until the finger lifts, without stepping', (
    tester,
  ) async {
    final log = await _pump(tester);
    final center = tester.getCenter(find.byType(StoryGestures));

    final finger = await tester.startGesture(center);
    await tester.pump(const Duration(seconds: 3));

    // Still paused: nothing resumed it while the finger is down.
    expect(log.events, ['pause']);
    expect(log.held, isTrue, reason: 'controls hide during a hold');

    await finger.up();
    await tester.pump();
    expect(log.events, ['pause', 'resume']);
    expect(log.held, isFalse);
  });

  testWidgets('a quick tap steps forward on the right, back on the left', (
    tester,
  ) async {
    final log = await _pump(tester);
    final size = tester.getSize(find.byType(StoryGestures));

    await tester.tapAt(Offset(size.width * 0.8, size.height / 2));
    await tester.tapAt(Offset(size.width * 0.1, size.height / 2));

    expect(log.events, [
      'pause',
      'resume',
      'forward',
      'pause',
      'resume',
      'back',
    ]);
  });

  testWidgets('a slow pull-down keeps the controls on screen', (tester) async {
    final log = await _pump(tester);
    final center = tester.getCenter(find.byType(StoryGestures));

    final finger = await tester.startGesture(center);
    await finger.moveBy(const Offset(0, 40));
    await tester.pump(const Duration(seconds: 1));

    expect(log.held, isFalse, reason: 'a drag is not a hold');
    expect(log.events, isNot(contains('forward')));

    await finger.up();
    await tester.pumpAndSettle();
  });

  testWidgets('pulling down far enough closes', (tester) async {
    final log = await _pump(tester);
    final size = tester.getSize(find.byType(StoryGestures));

    await tester.dragFrom(
      Offset(size.width / 2, size.height / 4),
      Offset(0, size.height / 2),
    );
    await tester.pumpAndSettle();

    expect(log.events, contains('dismiss'));
    expect(log.events, isNot(contains('forward')));
    expect(
      log.events.sublist(log.events.indexOf('dismiss')),
      isNot(contains('resume')),
      reason: 'a closing story must not play on and finish twice',
    );
    expect(log.events.where((e) => e == 'resume'), isEmpty);
  });

  testWidgets('a short pull resumes once, after it springs back', (
    tester,
  ) async {
    final log = await _pump(tester);
    final center = tester.getCenter(find.byType(StoryGestures));

    final finger = await tester.startGesture(center);
    // The first move only wins the drag; the second pulls the page.
    await finger.moveBy(const Offset(0, 30));
    await finger.moveBy(const Offset(0, 60));
    await tester.pump();
    await finger.up();
    await tester.pump();
    expect(log.events, isNot(contains('resume')), reason: 'still pulled');

    await tester.pumpAndSettle();
    expect(log.events.where((e) => e == 'resume'), hasLength(1));
    expect(log.events, isNot(contains('dismiss')));
  });
}
