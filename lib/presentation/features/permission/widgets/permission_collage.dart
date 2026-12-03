import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_images.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/photo_card.dart';

/// Hero photo with floating "where" and "when" pills, showing what we read.
///
/// Laid out on a fixed design canvas; the parent scales it to fit.
class PermissionCollage extends StatelessWidget {
  const PermissionCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.welcomeCanvasWidth,
      height: AppSizes.permissionCanvasHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned(
            top: AppSizes.permissionPhotoTop,
            left: 0,
            right: 0,
            child: Center(
              child: PhotoCard(
                image: AssetImage(AppImages.permissionUbud),
                width: AppSizes.permissionPhotoWidth,
                height: AppSizes.permissionPhotoHeight,
                angleDegrees: AppSizes.permissionPhotoAngle,
                borderWidth: AppSizes.permissionPhotoBorder,
                radius: AppSizes.permissionPhotoRadius,
                shadows: AppShadows.photoHero,
              ),
            ),
          ),
          Positioned(
            top: AppSizes.permissionPlaceTop,
            left: AppSizes.permissionPlaceLeft,
            child: _tilted(
              AppSizes.permissionPlaceAngle,
              const AppPill(label: AppStrings.permissionPlace),
            ),
          ),
          Positioned(
            top: AppSizes.permissionDateTop,
            right: AppSizes.permissionDateRight,
            child: _tilted(
              AppSizes.permissionDateAngle,
              const AppPill(label: AppStrings.permissionDate),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tilted(double degrees, Widget child) =>
      Transform.rotate(angle: degrees * math.pi / 180, child: child);
}
