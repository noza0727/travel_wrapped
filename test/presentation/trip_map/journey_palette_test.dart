import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';

import '../../helpers/journey_fixtures.dart';

List<Journey> _journeys(int count) => BuildJourneysUseCase.build(
  [
    for (var i = 0; i < count; i++) ...[
      ...stay(bangkok, DateTime(2019 + i, 3), 2),
      shot(tashkent, DateTime(2019 + i, 4)),
    ],
  ],
  home,
  const TripPreferences(),
);

void main() {
  test('oldest gets the first ramp color, newest the last', () {
    final journeys = _journeys(3);
    final palette = JourneyPalette(journeys);
    expect(palette.of(journeys.last).color, AppColors.journeyRamp.first);
    expect(palette.of(journeys.first).color, AppColors.journeyRamp.last);
    expect(palette.firstYear, 2019);
    expect(palette.lastYear, 2021);
  });

  test('the middle journey is interpolated between ramp stops', () {
    final journeys = _journeys(3);
    final middle = JourneyPalette(journeys).of(journeys[1]).color;
    expect(AppColors.journeyRamp, isNot(contains(middle)));
  });

  test('a single journey gets the newest color', () {
    final journeys = _journeys(1);
    expect(
      JourneyPalette(journeys).of(journeys.single).color,
      AppColors.journeyRamp.last,
    );
  });

  test('along goes from 35% of the tint toward the color to the color', () {
    const colors = (tint: Color(0xFFFFFFFF), color: Color(0xFF000000));
    expect(JourneyPalette.along(colors, 1), colors.color);
    expect(
      JourneyPalette.along(colors, 0),
      Color.lerp(colors.tint, colors.color, 0.35),
    );
  });
}
