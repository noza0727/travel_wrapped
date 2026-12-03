import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_images.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/common/flag_badge.dart';
import 'package:travel_wrapped/presentation/common/photo_card.dart';

/// Three tilted trip photos with flag badges and a map pin.
///
/// Laid out on a fixed design canvas; the parent scales it to fit.
class WelcomeCollage extends StatelessWidget {
  const WelcomeCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.welcomeCanvasWidth,
      height: AppSizes.welcomeCanvasHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned(
            left: AppSizes.welcomeBaliLeft,
            top: AppSizes.welcomeBaliTop,
            child: PhotoCard(
              image: AssetImage(AppImages.welcomeBali),
              width: AppSizes.welcomeBaliWidth,
              height: AppSizes.welcomeBaliHeight,
              angleDegrees: AppSizes.welcomeBaliAngle,
              badge: FlagBadge(flag: AppStrings.flagIndonesia),
            ),
          ),
          const Positioned(
            left: AppSizes.welcomeThaiLeft,
            top: AppSizes.welcomeThaiTop,
            child: PhotoCard(
              image: AssetImage(AppImages.welcomeThailand),
              width: AppSizes.welcomeThaiWidth,
              height: AppSizes.welcomeThaiHeight,
              angleDegrees: AppSizes.welcomeThaiAngle,
              badge: FlagBadge(flag: AppStrings.flagThailand),
              badgeCorner: PhotoCorner.topRight,
            ),
          ),
          const Positioned(
            left: AppSizes.welcomeMyLeft,
            top: AppSizes.welcomeMyTop,
            child: PhotoCard(
              image: AssetImage(AppImages.welcomeMalaysia),
              width: AppSizes.welcomeMyWidth,
              height: AppSizes.welcomeMyHeight,
              angleDegrees: AppSizes.welcomeMyAngle,
              shadows: AppShadows.photoRaised,
              badge: FlagBadge(flag: AppStrings.flagMalaysia),
              badgeCorner: PhotoCorner.bottomRight,
            ),
          ),
          Positioned(
            left: AppSizes.welcomePinLeft,
            top: AppSizes.welcomePinTop,
            child: _buildPin(context),
          ),
        ],
      ),
    );
  }

  Widget _buildPin(BuildContext context) {
    return Transform.rotate(
      angle: AppSizes.welcomePinAngle * math.pi / 180,
      child: Text(
        AppStrings.pinEmoji,
        style: Theme.of(context).textTheme.displayLarge
            ?.copyWith(fontSize: AppSizes.welcomePinSize),
      ),
    );
  }
}
