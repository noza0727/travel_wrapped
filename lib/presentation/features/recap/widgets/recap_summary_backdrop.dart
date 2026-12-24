import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';

/// Behind the last slide: a leaning wall of trip photos drifting slowly
/// up, dimmed to night so the card in front stands out.
class RecapSummaryBackdrop extends StatelessWidget {
  const RecapSummaryBackdrop({
    super.key,
    required this.photos,
    required this.progress,
  });

  final List<Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (photos.isNotEmpty)
          ClipRect(
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, child) => Transform.translate(
                offset: Offset(
                  0,
                  -RecapSizes.summaryWallDrift * progress.value,
                ),
                child: child,
              ),
              child: Transform.rotate(
                angle: RecapSizes.summaryWallTilt,
                child: Transform.scale(
                  scale: RecapSizes.summaryWallScale,
                  child: _Wall(photos: photos),
                ),
              ),
            ),
          ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.recapNightScrimDeep,
                AppColors.recapNightScrim,
                AppColors.recapNightScrim,
                AppColors.recapNightScrimDeep,
              ],
              stops: [0, 0.3, 0.6, 1],
            ),
          ),
        ),
      ],
    );
  }
}

/// Square photo tiles in columns, repeated until the space is full.
class _Wall extends StatelessWidget {
  const _Wall({required this.photos});

  final List<Uint8List> photos;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const columns = RecapSizes.summaryWallColumns;
        const gap = RecapSizes.summaryWallGap;
        final side = (constraints.maxWidth - gap * (columns - 1)) / columns;
        final rows = (constraints.maxHeight / (side + gap)).ceil() + 1;
        return OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: double.infinity,
          child: Column(
            children: [
              for (var row = 0; row < rows; row++)
                Padding(
                  padding: const EdgeInsets.only(bottom: gap),
                  child: Row(
                    children: [
                      for (var col = 0; col < columns; col++) ...[
                        if (col > 0) const SizedBox(width: gap),
                        _Tile(
                          photo: photos[(row * columns + col) % photos.length],
                          side: side,
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.photo, required this.side});

  final Uint8List photo;
  final double side;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(RecapSizes.summaryWallRadius),
      child: Image.memory(
        photo,
        width: side,
        height: side,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => SizedBox.square(dimension: side),
      ),
    );
  }
}
