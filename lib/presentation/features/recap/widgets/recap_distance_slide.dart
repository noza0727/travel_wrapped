import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_night_globe.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// Slide 3: "24,350 km travelled", the Earth at night with the visited
/// places lit up, a ring showing how far around it that is, and flights vs
/// road trips.
class RecapDistanceSlide extends StatelessWidget {
  const RecapDistanceSlide({
    super.key,
    required this.recap,
    required this.outlines,
    required this.progress,
  });

  final TravelRecap recap;
  final List<CountryOutline> outlines;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return RecapStatAndPicture(
      stat: RecapStat(
        number: recap.distanceKm.round(),
        word: RecapStrings.kmWord,
        progress: progress,
        numberColor: AppColors.textOnPhoto,
        wordColor: AppColors.primary,
        caption: RecapStrings.travelled,
        captionColor: AppColors.textOnPhoto,
      ),
      picture: Padding(
        padding: const EdgeInsets.symmetric(horizontal: RecapSizes.screenInset),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _EarthRing(
                    recap: recap,
                    outlines: outlines,
                    progress: progress,
                  ),
                ),
              ),
            ),
            Text(
              RecapStrings.aroundEarth(recap.earthLaps),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.textOnPhoto,
              ),
            ),
            const SizedBox(height: RecapSizes.gap),
            Wrap(
              spacing: RecapSizes.gap,
              runSpacing: RecapSizes.gap,
              alignment: WrapAlignment.center,
              children: [
                RecapPopIn(
                  progress: progress,
                  index: 3,
                  child: RecapChip(
                    label: RecapStrings.flights(recap.flightCount),
                  ),
                ),
                RecapPopIn(
                  progress: progress,
                  index: 4,
                  child: RecapChip(
                    label: RecapStrings.roadTrips(recap.roadCount),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EarthRing extends StatelessWidget {
  const _EarthRing({
    required this.recap,
    required this.outlines,
    required this.progress,
  });

  final TravelRecap recap;
  final List<CountryOutline> outlines;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final visited = {for (final c in recap.countries) c.code};
    final lights = [for (final c in recap.cities) c.location];
    return SizedBox.square(
      dimension: RecapSizes.ringSize,
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) {
          final growth = recapGrowth(progress);
          return CustomPaint(
            painter: _RingPainter(math.min(recap.earthLaps, 1) * growth),
            child: Padding(
              padding: const EdgeInsets.all(
                RecapSizes.ringStroke + RecapSizes.globeInset,
              ),
              child: RecapNightGlobe(
                outlines: outlines,
                visitedCodes: visited,
                lights: lights,
                growth: growth,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A round track with [fraction] of it filled, starting at the top.
class _RingPainter extends CustomPainter {
  _RingPainter(this.fraction);

  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(RecapSizes.ringStroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = RecapSizes.ringStroke
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        paint..color = AppColors.recapRingTrack,
      )
      ..drawArc(
        rect,
        -math.pi / 2,
        math.pi * 2 * fraction,
        false,
        paint..color = AppColors.primary,
      );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.fraction != fraction;
}
