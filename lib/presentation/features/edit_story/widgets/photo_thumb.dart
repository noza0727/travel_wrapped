import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_state.dart';

/// Rounded photo tile that asks [EditStoryCubit] for its thumbnail when it
/// first appears, so long grids only load what is on screen.
class PhotoThumb extends StatefulWidget {
  const PhotoThumb({
    super.key,
    required this.photoId,
    this.onTap,
    this.onLongPress,
    this.selected = false,
    this.dimmed = false,
    this.radius = AppSizes.editThumbRadius,
  });

  final String photoId;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Draws a yellow ring and a check, e.g. on the current cover.
  final bool selected;

  /// Fades the photo, e.g. when it is already in the story.
  final bool dimmed;
  final double radius;

  @override
  State<PhotoThumb> createState() => _PhotoThumbState();
}

class _PhotoThumbState extends State<PhotoThumb> {
  @override
  void initState() {
    super.initState();
    context.read<EditStoryCubit>().loadThumbnail(widget.photoId);
  }

  @override
  void didUpdateWidget(PhotoThumb old) {
    super.didUpdateWidget(old);
    if (old.photoId != widget.photoId) {
      context.read<EditStoryCubit>().loadThumbnail(widget.photoId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = context.select<EditStoryCubit, Uint8List?>(
      (c) => switch (c.state) {
        EditStoryLoaded(:final thumbnails) => thumbnails[widget.photoId],
        _ => null,
      },
    );
    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: Opacity(
        opacity: widget.dimmed ? AppSizes.pickerTakenOpacity : 1,
        child: Container(
          foregroundDecoration: widget.selected
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.radius),
                  border: Border.all(
                    color: AppColors.primary,
                    width: AppSizes.editSelectedBorder,
                  ),
                )
              : null,
          decoration: BoxDecoration(
            color: AppColors.photoPlaceholder,
            borderRadius: BorderRadius.circular(widget.radius),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (bytes != null)
                Image.memory(
                  bytes,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              if (widget.selected) const _CheckBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

class _CheckBadge extends StatelessWidget {
  const _CheckBadge();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: AppSizes.editRemoveInset,
      right: AppSizes.editRemoveInset,
      child: Container(
        width: AppSizes.editRemoveBadge,
        height: AppSizes.editRemoveBadge,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          AppIcons.check,
          size: AppSizes.editRemoveIcon,
          color: AppColors.onPrimary,
        ),
      ),
    );
  }
}
