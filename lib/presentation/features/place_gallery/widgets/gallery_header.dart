import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/constants/gallery_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/common/app_back_button.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/pin_badge.dart';

/// Back button, the place's map pin photo (round, with a pin badge), its
/// name and a line under it. Tapping the pin photo opens it full screen.
class GalleryHeader extends StatelessWidget {
  const GalleryHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onPinTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onPinTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        const AppBackButton(),
        const SizedBox(width: AppSizes.md),
        _PinPhoto(place: title, onTap: onPinTap),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.headlineSmall,
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The round photo a place shows on its map pin, like a profile picture.
class _PinPhoto extends StatelessWidget {
  const _PinPhoto({required this.place, required this.onTap});

  final String place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bytes = context.select<PlaceGalleryCubit, Uint8List?>(
      (c) => c.state.thumbnails[c.state.pinPhotoId],
    );
    return Semantics(
      container: true,
      button: true,
      label: context.l10n.pinPhotoOf(place),
      hint: context.l10n.pinPhotoHint,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox.square(
          dimension: GallerySizes.pinPhoto + GallerySizes.pinBadgeOverhang,
          child: Stack(
            children: [
              Container(
                width: GallerySizes.pinPhoto,
                height: GallerySizes.pinPhoto,
                padding: const EdgeInsets.all(GallerySizes.pinPhotoRing),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  boxShadow: AppShadows.badge,
                ),
                child: ClipOval(
                  child: bytes == null
                      ? const ColoredBox(color: AppColors.photoPlaceholder)
                      : Image.memory(
                          bytes,
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: AppColors.photoPlaceholder,
                          ),
                        ),
                ),
              ),
              const Positioned(right: 0, bottom: 0, child: PinBadge()),
            ],
          ),
        ),
      ),
    );
  }
}
