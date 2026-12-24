import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_photo.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// Slide 7: the day with the most photos, where it was, and a few of them.
class RecapDaySlide extends StatelessWidget {
  const RecapDaySlide({
    super.key,
    required this.day,
    required this.photos,
    required this.progress,
  });

  final RecapDay day;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final white = textTheme.titleLarge?.copyWith(color: AppColors.textOnPhoto);
    return RecapStatAndPicture(
      header: [
        Padding(
          padding: const EdgeInsets.only(left: RecapSizes.contentInset),
          child: Text(
            RecapStrings.busiestDay,
            style: textTheme.titleLarge?.copyWith(color: AppColors.sun),
          ),
        ),
      ],
      stat: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.only(
            left: RecapSizes.contentInset - RecapSizes.numberInset,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.dateRange(day.date, day.date),
                style: textTheme.displayMedium?.copyWith(
                  color: AppColors.textOnPhoto,
                ),
              ),
              RecapCountUp(
                value: day.photoCount,
                progress: progress,
                suffix: RecapStrings.dayPhotos(day.photoCount),
                style: textTheme.displayLarge?.copyWith(
                  color: AppColors.primary,
                ),
              ),
              Text(
                RecapStrings.dayPlace(day.country.flag, day.place),
                style: white,
              ),
            ],
          ),
        ),
      ),
      picture: RecapCanvas(
        alignment: Alignment.center,
        width: RecapSizes.dayCanvasWidth,
        height: RecapSizes.dayCanvasHeight,
        children: [
          for (var i = 0; i < day.photoIds.length; i++)
            Positioned(
              left: RecapSizes.dayLefts[i],
              top: RecapSizes.dayTops[i],
              child: RecapPopIn(
                progress: progress,
                index: 3 + i * 2,
                child: RecapPhoto(
                  bytes: photos[day.photoIds[i]],
                  width: RecapSizes.dayWidth,
                  height: RecapSizes.dayHeight,
                  angleDegrees: RecapSizes.dayAngles[i],
                  border: RecapSizes.photoBorderLg,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
