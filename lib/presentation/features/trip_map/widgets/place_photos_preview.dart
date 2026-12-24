import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';

/// A peek at a place's first photos with an arrow on the right; tapping
/// anywhere on it opens the place's gallery.
class PlacePhotosPreview extends StatefulWidget {
  const PlacePhotosPreview({
    super.key,
    required this.place,
    required this.photoIds,
    required this.thumbnails,
    required this.onNeed,
    required this.onOpen,
  });

  /// Place name, for screen readers.
  final String place;
  final List<String> photoIds;
  final Map<String, Uint8List> thumbnails;

  /// Called once with the photo IDs the preview shows.
  final ValueChanged<List<String>> onNeed;

  /// Opens the gallery.
  final VoidCallback onOpen;

  @override
  State<PlacePhotosPreview> createState() => _PlacePhotosPreviewState();
}

class _PlacePhotosPreviewState extends State<PlacePhotosPreview> {
  List<String> get _shown =>
      widget.photoIds.take(MapSizes.previewPhotos).toList();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onNeed(_shown);
    });
  }

  @override
  Widget build(BuildContext context) {
    final shown = _shown;
    return Semantics(
      container: true,
      button: true,
      label: context.l10n.seeAllPhotos(widget.place),
      child: GestureDetector(
        onTap: widget.onOpen,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: MapSizes.rowPaddingH),
          child: Row(
            children: [
              for (var i = 0; i < MapSizes.previewPhotos; i++) ...[
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: i < shown.length
                        ? _buildPhoto(widget.thumbnails[shown[i]])
                        : const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(width: MapSizes.stripGap),
              ],
              const SizedBox(width: MapSizes.stripGap),
              Container(
                width: MapSizes.backButton,
                height: MapSizes.backButton,
                decoration: const BoxDecoration(
                  color: AppColors.highlight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  AppIcons.forward,
                  size: AppSizes.iconMd,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoto(Uint8List? bytes) => ClipRRect(
    borderRadius: BorderRadius.circular(MapSizes.placeThumbRadius),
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
