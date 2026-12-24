import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/constants/gallery_sizes.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_state.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/pin_badge.dart';

/// A square grid tile that asks [PlaceGalleryCubit] for its thumbnail when
/// it first appears, so long grids only load what is on screen.
class GalleryThumb extends StatefulWidget {
  const GalleryThumb({
    super.key,
    required this.photoId,
    required this.place,
    required this.number,
    required this.onTap,
    required this.onLongPress,
  });

  final String photoId;

  /// Place name and 1-based position, for screen readers.
  final String place;
  final int number;
  final VoidCallback onTap;

  /// Opens the pin photo menu for this photo.
  final VoidCallback onLongPress;

  @override
  State<GalleryThumb> createState() => _GalleryThumbState();
}

class _GalleryThumbState extends State<GalleryThumb> {
  @override
  void initState() {
    super.initState();
    context.read<PlaceGalleryCubit>().loadThumbnail(widget.photoId);
  }

  @override
  void didUpdateWidget(GalleryThumb old) {
    super.didUpdateWidget(old);
    if (old.photoId != widget.photoId) {
      context.read<PlaceGalleryCubit>().loadThumbnail(widget.photoId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = context.select<PlaceGalleryCubit, Uint8List?>(
      (c) => switch (c.state) {
        PlaceGalleryShowing(:final thumbnails) => thumbnails[widget.photoId],
      },
    );
    final isPin = context.select<PlaceGalleryCubit, bool>(
      (c) => c.state.pinPhotoId == widget.photoId,
    );
    final label = context.l10n.placePhoto(widget.number, widget.place);
    return Semantics(
      container: true,
      button: true,
      label: isPin ? '$label, ${context.l10n.pinPhotoBadge}' : label,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildPhoto(bytes),
            if (isPin)
              const Positioned(
                top: GallerySizes.pinBadgeInset,
                right: GallerySizes.pinBadgeInset,
                child: PinBadge(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoto(Uint8List? bytes) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.galleryThumbRadius),
      child: bytes == null
          ? const ColoredBox(color: AppColors.photoPlaceholder)
          : Image.memory(
              bytes,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppColors.photoPlaceholder),
            ),
    );
  }
}
