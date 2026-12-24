import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/route_curve.dart';

void main() {
  test('there-and-back road legs bend apart', () {
    final legs = RouteCurve.legs(
      const [Offset(0, 0), Offset(100, 0), Offset(0, 0)],
      const [false, false],
    );
    final there = legs[0].at(0.5).dy, back = legs[1].at(0.5).dy;
    expect(there, isNot(closeTo(back, 1)));
    expect(there.sign, isNot(back.sign));
  });

  test('flights arc wider than road legs', () {
    final legs = RouteCurve.legs(
      const [Offset(0, 0), Offset(100, 0), Offset(200, 0)],
      const [true, false],
    );
    final flight = legs[0].at(0.5).dy.abs();
    final road = legs[1].at(0.5).dy.abs();
    expect(road, greaterThan(0));
    expect(flight, greaterThan(road));
  });

  test('an arrow fits only when the leg is long enough for its head', () {
    final long = RouteCurve(Offset.zero, const Offset(100, 0), 0.16);
    final short = RouteCurve(Offset.zero, const Offset(8, 0), 0.16);
    Path? arrow(RouteCurve c) => c.arrow(
      startWidth: 1,
      endWidth: 4,
      end: 5,
      headLength: 10,
      headWidth: 11,
      notch: 3,
    );
    expect(arrow(long), isNotNull);
    expect(arrow(long)!.getBounds().right, lessThan(96));
    expect(arrow(short), isNull);
  });

  test('line and head are one shape at every zoom', () {
    for (final scale in [0.8, 0.9, 1.0, 1.1, 1.25]) {
      for (final length in [40.0, 73.0, 150.0, 400.0]) {
        final arrow = RouteCurve(Offset.zero, Offset(length, 0), 0.16).arrow(
          startWidth: 1.2 * scale,
          endWidth: 5 * scale,
          end: 9 * scale,
          headLength: 12 * scale,
          headWidth: 13 * scale,
          notch: 3.5 * scale,
        )!;
        expect(arrow.computeMetrics().length, 1, reason: '$scale × $length');
      }
    }
  });

  test('cuts a leg where it leaves and enters the pins', () {
    final leg = RouteCurve(Offset.zero, const Offset(100, 0), 0);
    expect(leg.cut(20, fromStart: true), closeTo(0.2, 0.03));
    expect(leg.cut(20, fromStart: false), closeTo(0.8, 0.03));
    expect(leg.cut(0, fromStart: true), 0);
    expect(
      leg.cut(80, fromStart: true),
      greaterThan(leg.cut(80, fromStart: false)),
    );
  });
}
