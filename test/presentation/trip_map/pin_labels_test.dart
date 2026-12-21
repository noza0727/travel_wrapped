import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_labels.dart';

List<PinLabelSide?> _place(List<PinToLabel> pins) => [
  for (final label in placePinLabels(
    pins,
    screen: const Size(400, 800),
    style: const TextStyle(fontSize: 12),
    scaler: TextScaler.noScaling,
    pinSize: MapSizes.focusPin,
  ))
    label?.side,
];

void main() {
  test('close pins alternate sides; far ones go right', () {
    expect(
      _place([
        (at: const Offset(150, 100), name: 'Bangkok'),
        (at: const Offset(150, 150), name: 'Krabi'),
        (at: const Offset(150, 200), name: 'Penang'),
        (at: const Offset(150, 500), name: 'Bali'),
      ]),
      [
        PinLabelSide.right,
        PinLabelSide.left,
        PinLabelSide.right,
        PinLabelSide.right,
      ],
    );
  });

  test('a pin near the right edge names itself on the left', () {
    expect(_place([(at: const Offset(360, 300), name: 'Bali')]), [
      PinLabelSide.left,
    ]);
  });

  test('a name that fits nowhere is left out; the photo stays', () {
    expect(
      _place([
        (at: const Offset(150, 300), name: 'Bangkok'),
        // Photos right next to it on both sides leave no room for a name.
        (at: const Offset(110, 300), name: 'A'),
        (at: const Offset(190, 300), name: 'B'),
      ]).first,
      isNull,
    );
  });

  group('legs', () {
    List<PlacedLabel?> placeWith(List<List<Offset>> legs) => placePinLabels(
      [(at: const Offset(150, 300), name: 'Ubud')],
      screen: const Size(400, 800),
      style: const TextStyle(fontSize: 12),
      scaler: TextScaler.noScaling,
      pinSize: MapSizes.focusPin,
      legs: legs,
    );

    test('a name moves to the left when a leg leaves to the right', () {
      final label = placeWith([
        [const Offset(150, 300), const Offset(390, 300)],
      ]).single!;
      expect(label.side, PinLabelSide.left);
      expect(label.rect.center.dy, closeTo(300, 1));
    });

    test('a name moves up or down when legs leave to both sides', () {
      final label = placeWith([
        [const Offset(150, 300), const Offset(390, 300)],
        [const Offset(150, 300), const Offset(0, 300)],
      ]).single!;
      expect((label.rect.center.dy - 300).abs(), greaterThan(5));
      final legY = label.rect.top > 300 ? label.rect.top : label.rect.bottom;
      expect(
        label.rect.top > 300 || label.rect.bottom < 300,
        isTrue,
        reason: 'name at $legY should clear the leg at y=300',
      );
    });
  });
}
