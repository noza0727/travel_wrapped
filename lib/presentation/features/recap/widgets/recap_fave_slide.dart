import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// The favourite spot's photo filling the whole screen, darkened at the
/// top and bottom so the white text reads.
class RecapFaveBackdrop extends StatelessWidget {
  const RecapFaveBackdrop({super.key, required this.photo});

  final Uint8List? photo;

  @override
  Widget build(BuildContext context) {
    final image = photo;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (image != null)
          Image.memory(
            image,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.storyScrim,
                AppColors.scrimClear,
                AppColors.scrimClear,
                AppColors.storyScrim,
              ],
              stops: [
                0,
                RecapSizes.faveScrimClearFrom,
                RecapSizes.faveScrimClearTo,
                1,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Slide 9: "Your fave spot 💛", the place's name, days and photos.
class RecapFaveSlide extends StatelessWidget {
  const RecapFaveSlide({
    super.key,
    required this.favorite,
    required this.progress,
  });

  final RecapCity favorite;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: RecapSizes.contentInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            RecapStrings.fave,
            style: textTheme.titleLarge?.copyWith(color: AppColors.textOnPhoto),
          ),
          const Spacer(),
          RecapPopIn(
            progress: progress,
            index: 2,
            child: Text(
              RecapStrings.city(favorite.country.flag, favorite.name),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: textTheme.displayMedium?.copyWith(
                fontSize: RecapSizes.faveName,
                height: 1,
                color: AppColors.textOnPhoto,
              ),
            ),
          ),
          const SizedBox(height: RecapSizes.gap),
          RecapPopIn(
            progress: progress,
            index: 5,
            child: RecapChip(
              label: AppStrings.visitMeta(
                favorite.dayCount,
                favorite.photoCount,
              ),
            ),
          ),
          const SizedBox(height: RecapSizes.gap),
          Text(
            RecapStrings.longestStay,
            style: textTheme.titleMedium?.copyWith(color: AppColors.sun),
          ),
        ],
      ),
    );
  }
}
