import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';

/// [value] counting up from zero during the first part of the slide:
/// quickly to the last few, then those tick by one at a time, each a
/// little slower than the one before, so the count lands softly.
class RecapCountUp extends StatelessWidget {
  const RecapCountUp({
    super.key,
    required this.value,
    required this.progress,
    required this.style,
    this.suffix = '',
  });

  final int value;

  /// How far the slide has played, 0–1.
  final Animation<double> progress;
  final TextStyle? style;

  /// Text after the number, e.g. " photos".
  final String suffix;

  /// The number shown when the count is [t] (0–1) of the way through.
  static int shownAt(int value, double t) {
    final tail = math.min(RecapSizes.countUpSlowTail, value);
    const fastEnd = RecapSizes.countUpFastEnd;
    if (t < fastEnd) return ((value - tail) * t / fastEnd).floor();
    // The k-th slow tick comes at (k / tail)² of the slow part, so the
    // gaps between ticks keep growing.
    final u = ((t - fastEnd) / (1 - fastEnd)).clamp(0.0, 1.0);
    return value - tail + (tail * math.sqrt(u)).floor();
  }

  @override
  Widget build(BuildContext context) {
    // Even-width digits, in a box sized for the final number, so nothing
    // around the count moves while it runs.
    final shown = DefaultTextStyle.of(context).style
        .merge(style)
        .copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
    final painter = TextPainter(
      text: TextSpan(text: _label(value), style: shown),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final size = painter.size;
    painter.dispose();
    return SizedBox.fromSize(
      size: size,
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) {
          final t = (progress.value / RecapSizes.countUpEnd).clamp(0.0, 1.0);
          return Text(
            _label(shownAt(value, t)),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: shown,
          );
        },
      ),
    );
  }

  String _label(int n) => '${AppStrings.grouped(n)}$suffix';
}

/// Pops [child] in (grows with a slight overshoot and fades in) when the
/// slide reaches its turn; [index] staggers several in a row.
class RecapPopIn extends StatelessWidget {
  const RecapPopIn({
    super.key,
    required this.progress,
    required this.child,
    this.index = 0,
  });

  final Animation<double> progress;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = RecapSizes.popInStart + index * RecapSizes.popInStep;
    return AnimatedBuilder(
      animation: progress,
      child: child,
      builder: (context, child) {
        final t = ((progress.value - start) / RecapSizes.popInLength).clamp(
          0.0,
          1.0,
        );
        return Opacity(
          opacity: Curves.easeOut.transform(t),
          child: Transform.scale(
            scale:
                RecapSizes.popInFrom +
                (1 - RecapSizes.popInFrom) * Curves.easeOutBack.transform(t),
            child: child,
          ),
        );
      },
    );
  }
}

/// How much of a bar or ring has grown at [progress], 0–1.
double recapGrowth(Animation<double> progress) => Curves.easeOutCubic.transform(
  (progress.value / RecapSizes.countUpEnd).clamp(0.0, 1.0),
);
