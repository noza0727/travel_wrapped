import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';

/// A journey's two colors: [tint] at its first point, [color] at its last.
typedef JourneyColors = ({Color tint, Color color});

/// Colors journeys by time: where a journey's start falls between the
/// oldest and newest journey picks its place on [AppColors.journeyRamp].
class JourneyPalette {
  /// Builds the palette for [journeys].
  JourneyPalette(List<Journey> journeys)
    : _colors = _assign(journeys),
      firstYear = journeys.isEmpty
          ? null
          : journeys.map((j) => j.startedAt.year).reduce(_min),
      lastYear = journeys.isEmpty
          ? null
          : journeys.map((j) => j.startedAt.year).reduce(_max);

  final Map<String, JourneyColors> _colors;

  /// Year of the oldest and newest journey, for the ramp bar's labels.
  final int? firstYear, lastYear;

  /// Colors of [journey].
  JourneyColors of(Journey journey) =>
      _colors[journey.id] ??
      (tint: AppColors.journeyRampTint.last, color: AppColors.journeyRamp.last);

  /// Color [fraction] (0..1) of the way along a journey's route: from 35%
  /// between tint and color at the start to the full color at the end.
  static Color along(JourneyColors colors, double fraction) => Color.lerp(
    colors.tint,
    colors.color,
    MapSizes.rampTintStart + (1 - MapSizes.rampTintStart) * fraction,
  )!;

  static Map<String, JourneyColors> _assign(List<Journey> journeys) {
    if (journeys.isEmpty) return const {};
    final starts = journeys.map((j) => j.startedAt.millisecondsSinceEpoch);
    final oldest = starts.reduce(_min);
    final span = starts.reduce(_max) - oldest;
    return {
      for (final j in journeys)
        j.id: _sample(
          span == 0 ? 1 : (j.startedAt.millisecondsSinceEpoch - oldest) / span,
        ),
    };
  }

  /// Interpolates both ramps at [t] (0 = oldest, 1 = newest).
  static JourneyColors _sample(double t) {
    const ramp = AppColors.journeyRamp;
    final at = t.clamp(0.0, 1.0) * (ramp.length - 1);
    final i = at.floor().clamp(0, ramp.length - 2);
    final f = at - i;
    return (
      tint: Color.lerp(
        AppColors.journeyRampTint[i],
        AppColors.journeyRampTint[i + 1],
        f,
      )!,
      color: Color.lerp(ramp[i], ramp[i + 1], f)!,
    );
  }

  static int _min(int a, int b) => a < b ? a : b;
  static int _max(int a, int b) => a > b ? a : b;
}
