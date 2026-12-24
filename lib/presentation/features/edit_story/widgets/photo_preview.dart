import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_state.dart';

/// Pops [photo] out over a blurred screen, like a peek in Photos, so the
/// user can check it before choosing. Tap outside to close. Returns `true`
/// if they tapped "Use this photo".
///
/// [unavailable] explains why it can't be chosen (e.g. it is already in
/// the story); then no button is shown.
Future<bool> showPhotoPreview(
  BuildContext context, {
  required StoryMoment photo,
  String? unavailable,
}) async {
  HapticFeedback.mediumImpact();
  final cubit = context.read<EditStoryCubit>();
  final chosen = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColors.scrimClear,
    transitionDuration: const Duration(milliseconds: AppSizes.previewPopMs),
    transitionBuilder: _popOut,
    pageBuilder: (_, _, _) => BlocProvider.value(
      value: cubit,
      child: _PhotoPreview(photo: photo, unavailable: unavailable),
    ),
  );
  return chosen ?? false;
}

/// Blurs and dims the screen behind, and grows the card in with a slight
/// overshoot (a plain fade on the way out).
Widget _popOut(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final pop = CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );
  return AnimatedBuilder(
    animation: animation,
    child: child,
    builder: (context, child) {
      final t = animation.value;
      final sigma = AppSizes.previewBlurSigma * t;
      return BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: ColoredBox(
          color: AppColors.previewDim.withValues(
            alpha: AppColors.previewDim.a * t,
          ),
          child: FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween(
                begin: AppSizes.previewStartScale,
                end: 1.0,
              ).animate(pop),
              child: child,
            ),
          ),
        ),
      );
    },
  );
}

class _PhotoPreview extends StatefulWidget {
  const _PhotoPreview({required this.photo, required this.unavailable});

  final StoryMoment photo;
  final String? unavailable;

  @override
  State<_PhotoPreview> createState() => _PhotoPreviewState();
}

class _PhotoPreviewState extends State<_PhotoPreview> {
  String get _id => widget.photo.photoId;

  @override
  void initState() {
    super.initState();
    context.read<EditStoryCubit>().loadScreenPhoto(_id);
  }

  void _close([bool chosen = false]) => Navigator.of(context).pop(chosen);

  @override
  Widget build(BuildContext context) {
    final unavailable = widget.unavailable;
    return GestureDetector(
      // Taps outside the card close it, like the barrier would.
      behavior: HitTestBehavior.opaque,
      onTap: _close,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Shrinks on small screens so the button always fits.
                // Absorbs taps so pressing the photo doesn't close it.
                Flexible(
                  child: GestureDetector(
                    onTap: () {},
                    child: _buildCard(context),
                  ),
                ),
                const SizedBox(height: AppSizes.lg),
                AppPill(
                  label: context.l10n.dayWithWeekday(widget.photo.takenAt),
                ),
                const SizedBox(height: AppSizes.md),
                if (unavailable == null)
                  AppPrimaryButton(
                    label: context.l10n.usePhoto,
                    onPressed: () => _close(true),
                  )
                else
                  AppPill(label: unavailable),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The photo at its own shape, as big as fits, with rounded corners.
  Widget _buildCard(BuildContext context) {
    final (bytes, ready) = context.select<EditStoryCubit, (Uint8List?, bool)>(
      (c) => switch (c.state) {
        EditStoryLoaded(
          :final screenPhotos,
          :final thumbnails,
          :final failedScreenPhotos,
        ) =>
          (
            screenPhotos[_id] ?? thumbnails[_id],
            screenPhotos.containsKey(_id) || failedScreenPhotos.contains(_id),
          ),
        _ => (null, true),
      },
    );
    final maxHeight =
        MediaQuery.sizeOf(context).height * AppSizes.previewMaxHeightFraction;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          boxShadow: AppShadows.photoHero,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (bytes == null)
                const SizedBox.square(
                  dimension: AppSizes.previewPlaceholderSize,
                  child: ColoredBox(color: AppColors.photoPlaceholder),
                )
              else
                // Sizes itself to the photo's own shape within the limits.
                Image.memory(
                  bytes,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => const SizedBox.square(
                    dimension: AppSizes.previewPlaceholderSize,
                    child: ColoredBox(color: AppColors.photoPlaceholder),
                  ),
                ),
              if (!ready)
                const Positioned.fill(
                  child: AppLoadingIndicator(color: AppColors.textOnPhoto),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
