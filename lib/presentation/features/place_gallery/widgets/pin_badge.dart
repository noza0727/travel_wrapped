import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/gallery_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// A small round pin: marks the photo a place shows on the map.
class PinBadge extends StatelessWidget {
  const PinBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: GallerySizes.pinBadge,
      height: GallerySizes.pinBadge,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: AppShadows.badge,
      ),
      child: const Icon(
        AppIcons.pin,
        size: GallerySizes.pinBadgeIcon,
        color: AppColors.onPrimary,
      ),
    );
  }
}
