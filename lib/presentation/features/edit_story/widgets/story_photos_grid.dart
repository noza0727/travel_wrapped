import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_thumb.dart';

/// The story's photos in order: tap to swap, ✕ to remove, ＋ to add.
class StoryPhotosGrid extends StatelessWidget {
  const StoryPhotosGrid({
    super.key,
    required this.story,
    required this.onReplace,
    required this.onRemove,
    this.onAdd,
  });

  final List<StoryMoment> story;
  final ValueChanged<String> onReplace;
  final ValueChanged<String> onRemove;

  /// `null` hides the add tile, e.g. when the story is full.
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final canRemove = story.length > 1;
    return GridView.count(
      crossAxisCount: AppSizes.editGridColumns,
      mainAxisSpacing: AppSizes.sm,
      crossAxisSpacing: AppSizes.sm,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        for (final m in story)
          Stack(
            key: ValueKey(m.photoId),
            fit: StackFit.expand,
            children: [
              PhotoThumb(photoId: m.photoId, onTap: () => onReplace(m.photoId)),
              if (canRemove)
                Positioned(
                  top: AppSizes.editRemoveInset,
                  right: AppSizes.editRemoveInset,
                  child: _RemoveBadge(onTap: () => onRemove(m.photoId)),
                ),
            ],
          ),
        if (onAdd case final add?) _AddTile(onTap: add),
      ],
    );
  }
}

class _RemoveBadge extends StatelessWidget {
  const _RemoveBadge({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.removePhoto,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: AppSizes.editRemoveBadge,
          height: AppSizes.editRemoveBadge,
          decoration: const BoxDecoration(
            color: AppColors.textPrimary,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            AppIcons.close,
            size: AppSizes.editRemoveIcon,
            color: AppColors.textOnPhoto,
          ),
        ),
      ),
    );
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.addPhoto,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.editThumbRadius),
            border: Border.all(
              color: AppColors.border,
              width: AppSizes.buttonBorder,
            ),
          ),
          child: const Icon(
            AppIcons.add,
            size: AppSizes.iconLg,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
