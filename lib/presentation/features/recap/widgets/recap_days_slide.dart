import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_photo.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// Slide 1: "Your travels, wrapped 🎁 — 20 days on the road".
class RecapDaysSlide extends StatelessWidget {
  const RecapDaysSlide({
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
    final textTheme = Theme.of(context).textTheme;
    final ids = recap.highlightPhotoIds;
    Uint8List? photo(int i) => i < ids.length ? photos[ids[i]] : null;
    return RecapStatAndPicture(
      header: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: RecapSizes.contentInset,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                RecapStrings.title,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.textOnPhoto,
                ),
              ),
              Text(
                RecapStrings.acrossTrips(recap.tripCount, recap.firstYear),
                style: textTheme.bodyLarge?.copyWith(color: AppColors.sun),
              ),
            ],
          ),
        ),
        const SizedBox(height: RecapSizes.gap),
      ],
      stat: RecapStat(
        number: recap.dayCount,
        word: RecapStrings.daysWord(recap.dayCount),
        progress: progress,
        numberColor: AppColors.textOnPhoto,
        wordColor: AppColors.primary,
        caption: RecapStrings.onTheRoad,
        captionColor: AppColors.textOnPhoto,
      ),
      picture: RecapCanvas(
        alignment: Alignment.bottomRight,
        width: RecapSizes.daysCanvasWidth,
        height: RecapSizes.daysCanvasHeight,
        children: [
          Positioned(
            left: RecapSizes.daysBackLeft,
            top: RecapSizes.daysBackTop,
            child: RecapPopIn(
              progress: progress,
              index: 2,
              child: RecapPhoto(
                bytes: photo(1),
                width: RecapSizes.daysBackWidth,
                height: RecapSizes.daysBackHeight,
                angleDegrees: RecapSizes.daysBackAngle,
                border: RecapSizes.photoBorderLg,
              ),
            ),
          ),
          Positioned(
            left: RecapSizes.daysFrontLeft,
            top: RecapSizes.daysFrontTop,
            child: RecapPopIn(
              progress: progress,
              index: 4,
              child: RecapPhoto(
                bytes: photo(0),
                width: RecapSizes.daysFrontWidth,
                height: RecapSizes.daysFrontHeight,
                angleDegrees: RecapSizes.daysFrontAngle,
                border: RecapSizes.photoBorderLg,
                radius: RecapSizes.photoRadiusLg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
