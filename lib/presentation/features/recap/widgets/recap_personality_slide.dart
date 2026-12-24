import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';

/// Emoji, name and one-liner of each personality.
extension PhotoPersonalityText on PhotoPersonality {
  String get emoji => switch (this) {
    PhotoPersonality.earlyBird => RecapStrings.earlyBirdEmoji,
    PhotoPersonality.explorer => RecapStrings.explorerEmoji,
    PhotoPersonality.sunsetChaser => RecapStrings.sunsetChaserEmoji,
    PhotoPersonality.nightOwl => RecapStrings.nightOwlEmoji,
  };

  String get label => switch (this) {
    PhotoPersonality.earlyBird => RecapStrings.earlyBird,
    PhotoPersonality.explorer => RecapStrings.explorer,
    PhotoPersonality.sunsetChaser => RecapStrings.sunsetChaser,
    PhotoPersonality.nightOwl => RecapStrings.nightOwl,
  };

  String get line => switch (this) {
    PhotoPersonality.earlyBird => RecapStrings.earlyBirdLine,
    PhotoPersonality.explorer => RecapStrings.explorerLine,
    PhotoPersonality.sunsetChaser => RecapStrings.sunsetChaserLine,
    PhotoPersonality.nightOwl => RecapStrings.nightOwlLine,
  };
}

/// Slide 8: when the user takes photos ("🌅 Sunset chaser") and an
/// hour-by-hour chart with the busiest hour highlighted.
class RecapPersonalitySlide extends StatelessWidget {
  const RecapPersonalitySlide({
    super.key,
    required this.personality,
    required this.peakHour,
    required this.hourCounts,
    required this.progress,
  });

  final PhotoPersonality personality;
  final int peakHour;
  final List<int> hourCounts;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: RecapSizes.contentInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: _Intro(personality: personality, progress: progress),
          ),
          const SizedBox(height: RecapSizes.gap),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  RecapStrings.peakHour(peakHour),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: RecapSizes.gap),
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: RecapSizes.chartMaxHeight,
                    ),
                    child: _HourChart(
                      counts: hourCounts,
                      peak: peakHour,
                      progress: progress,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: RecapSizes.wordTop),
          Row(
            children: [
              for (final h in RecapStrings.chartHours)
                Expanded(
                  child: Text(
                    RecapStrings.hour(h),
                    maxLines: 1,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.storyTrack,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Title, emoji, name and one-liner; shrinks on small phones with large
/// text instead of overflowing.
class _Intro extends StatelessWidget {
  const _Intro({required this.personality, required this.progress});

  final PhotoPersonality personality;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const white = AppColors.textOnPhoto;
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            RecapStrings.personalityTitle,
            style: textTheme.titleLarge?.copyWith(color: AppColors.sun),
          ),
          const SizedBox(height: RecapSizes.gapLg),
          RecapPopIn(
            progress: progress,
            child: Text(
              personality.emoji,
              style: textTheme.displayLarge?.copyWith(
                fontSize: RecapSizes.personalityEmoji,
              ),
            ),
          ),
          const SizedBox(height: RecapSizes.gap),
          Text(
            personality.label,
            style: textTheme.displayMedium?.copyWith(color: white),
          ),
          const SizedBox(height: RecapSizes.gap),
          Text(
            personality.line,
            style: textTheme.titleMedium?.copyWith(color: white),
          ),
        ],
      ),
    );
  }
}

/// One bar per hour, growing as the slide starts; the peak is yellow.
class _HourChart extends StatelessWidget {
  const _HourChart({
    required this.counts,
    required this.peak,
    required this.progress,
  });

  final List<int> counts;
  final int peak;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final most = math.max(1, counts.reduce(math.max));
    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final growth = recapGrowth(progress);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var h = 0; h < counts.length; h++) ...[
              if (h > 0) const SizedBox(width: RecapSizes.barGap),
              Expanded(
                child: FractionallySizedBox(
                  alignment: Alignment.bottomCenter,
                  heightFactor:
                      math.max(RecapSizes.barMinFraction, counts[h] / most) *
                      growth,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: h == peak
                          ? AppColors.primary
                          : AppColors.storyTrack,
                      borderRadius: BorderRadius.circular(RecapSizes.barRadius),
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
