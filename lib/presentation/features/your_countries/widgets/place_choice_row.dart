import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// One tappable place in "Your countries": photo, name, details and a
/// round include toggle. Hidden places are dimmed.
class PlaceChoiceRow extends StatelessWidget {
  const PlaceChoiceRow({
    super.key,
    required this.title,
    required this.meta,
    required this.included,
    required this.onTap,
    this.thumbnail,
    this.hint,
  });

  final String title;
  final String meta;
  final bool included;
  final VoidCallback onTap;
  final Uint8List? thumbnail;

  /// Small coral note under the details, e.g. "Just a layover?".
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      toggled: included,
      label: title,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSizes.choiceRowPadding),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            boxShadow: AppShadows.chip,
          ),
          child: Row(
            children: [
              _dimmed(_buildThumbnail()),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: _dimmed(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: textTheme.titleMedium),
                      const SizedBox(height: AppSizes.xs / 2),
                      Text(
                        meta,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      if (hint != null) ...[
                        const SizedBox(height: AppSizes.xs),
                        _Hint(hint!),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              _IncludeToggle(included: included),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dimmed(Widget child) => AnimatedOpacity(
    opacity: included ? 1 : AppSizes.choiceHiddenOpacity,
    duration: const Duration(milliseconds: AppSizes.pressDurationMs * 2),
    child: child,
  );

  Widget _buildThumbnail() {
    final bytes = thumbnail;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusSm),
      child: Container(
        width: AppSizes.choiceThumb,
        height: AppSizes.choiceThumb,
        color: AppColors.photoPlaceholder,
        child: bytes == null
            ? null
            : Image.memory(
                bytes,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.hintPaddingH,
        vertical: AppSizes.hintPaddingV,
      ),
      decoration: BoxDecoration(
        color: AppColors.coralTint,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
      ),
      child: Text(text, style: Theme.of(context).textTheme.labelMedium),
    );
  }
}

/// Yellow ✓ circle when included, empty outlined circle when hidden.
class _IncludeToggle extends StatelessWidget {
  const _IncludeToggle({required this.included});

  final bool included;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: AppSizes.pressDurationMs * 2),
      width: AppSizes.choiceToggle,
      height: AppSizes.choiceToggle,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: included ? AppColors.primary : AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: included ? AppColors.primaryEdge : AppColors.border,
          width: AppSizes.buttonBorder,
        ),
      ),
      child: included
          ? const Icon(
              AppIcons.check,
              size: AppSizes.iconMd,
              color: AppColors.onPrimary,
            )
          : null,
    );
  }
}
