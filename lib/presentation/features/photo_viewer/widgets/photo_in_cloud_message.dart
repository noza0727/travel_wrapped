import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';

/// Shown instead of a photo that is only in iCloud while the phone is
/// offline, with a small button to try again.
class PhotoInCloudMessage extends StatelessWidget {
  const PhotoInCloudMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.screenGutter),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.photoInCloud,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textOnPhoto,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            OutlinedButton(
              onPressed: () => context.read<PhotoViewerCubit>().retry(),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textOnPhoto,
                side: const BorderSide(color: AppColors.textOnPhoto),
                shape: const StadiumBorder(),
                textStyle: textTheme.titleSmall,
              ),
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      ),
    );
  }
}
