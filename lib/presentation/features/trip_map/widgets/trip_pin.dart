import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_labels.dart';

/// A round photo on the map with its place name in a pill beside it, and
/// optionally an older photo fanned out behind it. Never shows numbers.
class TripPin extends StatelessWidget {
  const TripPin({
    super.key,
    required this.name,
    required this.ring,
    required this.photo,
    required this.stacked,
    required this.labelSide,
    this.size = MapSizes.pin,
  });

  final String name;

  /// Ring color: the journey's color.
  final Color ring;

  /// Thumbnail bytes; a plain circle shows until they load.
  final Uint8List? photo;

  /// Whether an older trip's photo sits behind this one, and its bytes.
  final ({Uint8List? bytes})? stacked;
  final PinLabelSide labelSide;
  final double size;

  @override
  Widget build(BuildContext context) {
    final behind = stacked;
    return Semantics(
      label: AppStrings.tripPhoto(name),
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (labelSide != PinLabelSide.none) _buildLabel(context),
            if (behind != null)
              Positioned(
                left: MapSizes.pinStackShift,
                top: -MapSizes.pinStackShift,
                child: Transform.rotate(
                  angle: MapSizes.pinStackTurn,
                  child: _photo(behind.bytes, AppColors.routeWhite),
                ),
              ),
            _photo(photo, ring),
          ],
        ),
      ),
    );
  }

  Widget _photo(Uint8List? bytes, Color border) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.photoPlaceholder,
      image: bytes == null
          ? null
          : DecorationImage(
              image: MemoryImage(bytes),
              fit: BoxFit.cover,
              // A photo that can't be decoded keeps the plain circle.
              onError: (_, _) {},
            ),
      border: Border.all(
        color: AppColors.routeWhite,
        width: MapSizes.pinOutline,
        strokeAlign: BorderSide.strokeAlignOutside,
      ),
      boxShadow: const [
        BoxShadow(
          color: AppColors.pinShadow,
          offset: Offset(0, MapSizes.pinShadowY),
          blurRadius: MapSizes.pinShadowBlur,
        ),
      ],
    ),
    foregroundDecoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: border, width: MapSizes.pinRing),
    ),
  );

  Widget _buildLabel(BuildContext context) {
    final labelOnLeft = labelSide == PinLabelSide.left;
    final offset = size - MapSizes.pinLabelTuck;
    final pill = Container(
      padding: EdgeInsets.fromLTRB(
        labelOnLeft ? MapSizes.pinLabelPadNear : MapSizes.pinLabelPadFar,
        MapSizes.pinLabelPadV,
        labelOnLeft ? MapSizes.pinLabelPadFar : MapSizes.pinLabelPadNear,
        MapSizes.pinLabelPadV,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        boxShadow: AppShadows.chip,
      ),
      child: Text(
        name,
        maxLines: 1,
        style: Theme.of(context).textTheme.labelSmall,
      ),
    );
    return Positioned(
      left: labelOnLeft ? null : offset,
      right: labelOnLeft ? offset : null,
      top: 0,
      bottom: 0,
      child: Center(child: ExcludeSemantics(child: pill)),
    );
  }
}
