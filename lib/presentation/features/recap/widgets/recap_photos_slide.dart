import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// Slide 6: "847 photos — That's 42 a day 📸" over a wall of trip photos.
class RecapPhotosSlide extends StatelessWidget {
  const RecapPhotosSlide({
    super.key,
    required this.recap,
    required this.photos,
    required this.progress,
  });

  final TravelRecap recap;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return RecapStatAndPicture(
      stat: RecapStat(
        number: recap.photoCount,
        word: RecapStrings.photosWord(recap.photoCount),
        progress: progress,
        numberColor: AppColors.textPrimary,
        wordColor: AppColors.textOnPhoto,
        wordShadows: const [
          Shadow(
            color: AppColors.recapWordShadow,
            offset: Offset(0, RecapSizes.wordTop / 2),
          ),
        ],
        caption: RecapStrings.perDay(recap.photosPerDay),
        captionColor: AppColors.textPrimary,
      ),
      picture: Padding(
        padding: const EdgeInsets.fromLTRB(
          RecapSizes.wallGap * 2,
          RecapSizes.gapLg,
          RecapSizes.wallGap * 2,
          0,
        ),
        child: _Wall(
          ids: recap.wallPhotoIds,
          photos: photos,
          progress: progress,
        ),
      ),
    );
  }
}

/// Rows of square photos filling the space, the last one fading out at
/// the bottom; they pop in two at a time.
class _Wall extends StatelessWidget {
  const _Wall({
    required this.ids,
    required this.photos,
    required this.progress,
  });

  final List<String> ids;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    const columns = RecapSizes.wallColumns;
    const gap = RecapSizes.wallGap;
    return LayoutBuilder(
      builder: (context, constraints) {
        final tile = (constraints.maxWidth - gap * (columns - 1)) / columns;
        final fitRows = ((constraints.maxHeight + gap) / (tile + gap)).ceil();
        final rows = math.min(fitRows, (ids.length / columns).ceil());
        return ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.textOnPhoto, AppColors.scrimClear],
            stops: [RecapSizes.wallFadeFrom, 1],
          ).createShader(bounds),
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topCenter,
              maxHeight: double.infinity,
              child: Column(
                children: [
                  for (var r = 0; r < rows; r++) ...[
                    if (r > 0) const SizedBox(height: gap),
                    Row(
                      children: [
                        for (var c = 0; c < columns; c++) ...[
                          if (c > 0) const SizedBox(width: gap),
                          SizedBox.square(
                            dimension: tile,
                            child: r * columns + c < ids.length
                                ? RecapPopIn(
                                    progress: progress,
                                    index: (r * columns + c) ~/ 2,
                                    child: _Tile(
                                      bytes: photos[ids[r * columns + c]],
                                    ),
                                  )
                                : null,
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.bytes});

  final Uint8List? bytes;

  @override
  Widget build(BuildContext context) {
    final image = bytes;
    return ClipRRect(
      borderRadius: BorderRadius.circular(RecapSizes.wallRadius),
      child: image == null
          ? const ColoredBox(color: AppColors.coralTint)
          : Image.memory(
              image,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppColors.coralTint),
            ),
    );
  }
}
