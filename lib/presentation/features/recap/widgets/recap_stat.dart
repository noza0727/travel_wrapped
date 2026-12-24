import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';

/// A huge number counting up, its word under it ("20 / days") and an
/// optional caption. Shrinks to fit small phones and large text.
class RecapStat extends StatelessWidget {
  const RecapStat({
    super.key,
    required this.number,
    required this.word,
    required this.progress,
    required this.numberColor,
    required this.wordColor,
    this.numberSize = RecapSizes.number,
    this.caption,
    this.captionColor,
    this.wordShadows,
  });

  final int number;
  final String word;
  final Animation<double> progress;
  final Color numberColor;
  final Color wordColor;
  final double numberSize;
  final String? caption;
  final Color? captionColor;
  final List<Shadow>? wordShadows;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final caption = this.caption;
    const indent = RecapSizes.contentInset - RecapSizes.numberInset;
    // A long number shrinks to the width on its own; only when the whole
    // block is too tall does everything shrink together.
    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: constraints.maxWidth,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: RecapCountUp(
                  value: number,
                  progress: progress,
                  style: textTheme.displayLarge?.copyWith(
                    fontSize: numberSize,
                    height: RecapSizes.numberLineHeight,
                    letterSpacing: RecapSizes.numberTracking,
                    color: numberColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: indent),
              child: Text(
                word,
                style: textTheme.displayLarge?.copyWith(
                  color: wordColor,
                  shadows: wordShadows,
                ),
              ),
            ),
            if (caption != null)
              Padding(
                padding: const EdgeInsets.only(
                  left: indent,
                  top: RecapSizes.captionTop,
                ),
                child: Text(
                  caption,
                  style: textTheme.titleLarge?.copyWith(color: captionColor),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Optional [header], the [stat] (capped at [RecapSizes.statMaxFraction]
/// of the height), then [picture] filling everything left.
class RecapStatAndPicture extends StatelessWidget {
  const RecapStatAndPicture({
    super.key,
    this.header = const [],
    required this.stat,
    required this.picture,
  });

  final List<Widget> header;
  final Widget stat;
  final Widget picture;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...header,
          if (header.isEmpty) const SizedBox(height: RecapSizes.numberTopClear),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: constraints.maxHeight * RecapSizes.statMaxFraction,
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: RecapSizes.numberInset,
                right: RecapSizes.numberRightInset,
              ),
              child: stat,
            ),
          ),
          Expanded(child: picture),
        ],
      ),
    );
  }
}

/// A fixed-size design canvas, scaled to fill the space it is given.
class RecapCanvas extends StatelessWidget {
  const RecapCanvas({
    super.key,
    required this.alignment,
    required this.width,
    required this.height,
    required this.children,
  });

  final Alignment alignment;
  final double width;
  final double height;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: FittedBox(
        alignment: alignment,
        child: SizedBox(
          width: width,
          height: height,
          child: Stack(clipBehavior: Clip.none, children: children),
        ),
      ),
    );
  }
}

/// White rounded chip with one short line ("✈️ 8 flights").
class RecapChip extends StatelessWidget {
  const RecapChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RecapSizes.chipRadius),
        boxShadow: AppShadows.chip,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: RecapSizes.chipPaddingH,
          vertical: RecapSizes.chipPaddingV,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
