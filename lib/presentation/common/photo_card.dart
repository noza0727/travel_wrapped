import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// Which corner of a [PhotoCard] a badge hangs off.
enum PhotoCorner { topLeft, topRight, bottomLeft, bottomRight }

/// Polaroid-style photo: white border, rounded corners, soft shadow,
/// an optional tilt and an optional badge hanging off one corner.
class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.image,
    required this.width,
    required this.height,
    this.angleDegrees = 0,
    this.borderWidth = AppSizes.photoBorder,
    this.radius = AppSizes.photoRadius,
    this.shadows = AppShadows.photo,
    this.badge,
    this.badgeCorner = PhotoCorner.topLeft,
  });

  final ImageProvider image;
  final double width;
  final double height;
  final double angleDegrees;
  final double borderWidth;
  final double radius;
  final List<BoxShadow> shadows;
  final Widget? badge;
  final PhotoCorner badgeCorner;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angleDegrees * math.pi / 180,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(child: _buildFrame()),
            if (badge != null) _buildBadge(badge!),
          ],
        ),
      ),
    );
  }

  Widget _buildFrame() {
    return Container(
      padding: EdgeInsets.all(borderWidth),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadows,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - borderWidth),
        child: ColoredBox(
          color: AppColors.photoPlaceholder,
          child: Image(
            image: image,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) => const SizedBox.expand(),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(Widget child) {
    const offset = -AppSizes.badgeOverhang;
    final isTop =
        badgeCorner == PhotoCorner.topLeft ||
        badgeCorner == PhotoCorner.topRight;
    final isLeft =
        badgeCorner == PhotoCorner.topLeft ||
        badgeCorner == PhotoCorner.bottomLeft;
    return Positioned(
      top: isTop ? offset : null,
      bottom: isTop ? null : offset,
      left: isLeft ? offset : null,
      right: isLeft ? null : offset,
      child: child,
    );
  }
}
