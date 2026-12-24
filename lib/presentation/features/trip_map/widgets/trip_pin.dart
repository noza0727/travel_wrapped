import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_label.dart';

/// A round photo on the map, optionally with another photo fanned out
/// behind it. Its name pill is a separate [PinLabel]. Never shows numbers.
class TripPin extends StatelessWidget {
  const TripPin({
    super.key,
    required this.name,
    required this.ring,
    required this.photo,
    required this.stacked,
    this.size = MapSizes.pin,
    required this.onTap,
  });

  final String name;

  /// Ring color: the journey's color.
  final Color ring;

  /// Thumbnail bytes; a plain circle shows until they load.
  final Uint8List? photo;

  /// Whether an older trip's photo sits behind this one, and its bytes.
  final ({Uint8List? bytes})? stacked;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final behind = stacked;
    return Semantics(
      container: true,
      label: context.l10n.tripPhoto(name),
      button: true,
      child: GestureDetector(onTap: onTap, child: _buildPin(behind)),
    );
  }

  Widget _buildPin(({Uint8List? bytes})? behind) => SizedBox.square(
    dimension: size,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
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
  );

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
}
