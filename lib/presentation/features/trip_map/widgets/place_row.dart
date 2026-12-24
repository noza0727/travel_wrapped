import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';

/// One place in the "Your places" list: its photo, name, days and photos,
/// and dates. Tapping it picks the place; a picked row turns yellow and
/// scrolls into view, e.g. when its pin was tapped on the map.
class PlaceRow extends StatefulWidget {
  const PlaceRow({
    super.key,
    required this.name,
    required this.stop,
    required this.photo,
    required this.highlighted,
    required this.onTap,
  });

  final String name;
  final JourneyStop stop;

  /// Thumbnail bytes; a plain square shows until they load.
  final Uint8List? photo;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  State<PlaceRow> createState() => _PlaceRowState();
}

class _PlaceRowState extends State<PlaceRow> {
  @override
  void didUpdateWidget(PlaceRow old) {
    super.didUpdateWidget(old);
    if (widget.highlighted && !old.highlighted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Scrollable.ensureVisible(
          context,
          alignment: MapSizes.pickedRowAlignment,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : MapSizes.flyDuration,
          curve: Curves.easeInOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final quiet = textTheme.labelMedium?.copyWith(
      color: AppColors.textTertiary,
    );
    final stop = widget.stop;
    return Semantics(
      selected: widget.highlighted,
      child: Material(
        color: widget.highlighted ? AppColors.tabSelected : AppColors.surface,
        borderRadius: BorderRadius.circular(MapSizes.rowRadius),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(MapSizes.rowRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: MapSizes.rowPaddingH,
              vertical: MapSizes.placeRowPaddingV,
            ),
            child: Row(
              children: [
                _buildThumb(),
                const SizedBox(width: MapSizes.rowGap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.name, style: textTheme.bodyMedium),
                      Text(
                        context.l10n.visitMeta(stop.dayCount, stop.photoCount),
                        style: quiet,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: MapSizes.rowGap),
                Text(
                  context.l10n.shortDateRange(
                    stop.firstTakenAt,
                    stop.lastTakenAt,
                  ),
                  style: quiet,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThumb() {
    final bytes = widget.photo;
    return ClipRRect(
      borderRadius: BorderRadius.circular(MapSizes.placeThumbRadius),
      child: SizedBox.square(
        dimension: MapSizes.placeThumb,
        child: bytes == null
            ? const ColoredBox(color: AppColors.photoPlaceholder)
            : Image.memory(
                bytes,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) =>
                    const ColoredBox(color: AppColors.photoPlaceholder),
              ),
      ),
    );
  }
}
