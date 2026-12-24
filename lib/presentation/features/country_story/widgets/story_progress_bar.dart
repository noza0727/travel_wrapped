import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// One thin segment per photo: done ones full, the current one filling up.
class StoryProgressBar extends StatelessWidget {
  const StoryProgressBar({
    super.key,
    required this.count,
    required this.index,
    required this.progress,
    this.trackColor = AppColors.storyTrack,
    this.fillColor = AppColors.textOnPhoto,
  });

  final int count;
  final int index;

  /// How far the current photo has played, 0–1.
  final Animation<double> progress;
  final Color trackColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: AppSizes.storyProgressGap),
          Expanded(
            child: _Segment(
              fill: _fillOf(i),
              progress: progress,
              trackColor: trackColor,
              fillColor: fillColor,
            ),
          ),
        ],
      ],
    );
  }

  /// `null` means "follow [progress]".
  double? _fillOf(int i) => i < index ? 1 : (i > index ? 0 : null);
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.fill,
    required this.progress,
    required this.trackColor,
    required this.fillColor,
  });

  final double? fill;
  final Animation<double> progress;
  final Color trackColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusFull),
      child: SizedBox(
        height: AppSizes.storyProgressHeight,
        child: ColoredBox(
          color: trackColor,
          child: AnimatedBuilder(
            animation: progress,
            builder: (context, _) => FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: fill ?? progress.value,
              child: ColoredBox(color: fillColor),
            ),
          ),
        ),
      ),
    );
  }
}
