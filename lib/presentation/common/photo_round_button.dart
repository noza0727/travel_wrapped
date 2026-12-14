import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// Round see-through icon button that sits on a photo, e.g. edit and close.
class PhotoRoundButton extends StatelessWidget {
  const PhotoRoundButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;

  /// Spoken by screen readers.
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: AppSizes.flagBadgeMd,
          height: AppSizes.flagBadgeMd,
          decoration: const BoxDecoration(
            color: AppColors.storyCloseBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: AppSizes.iconMd,
            color: AppColors.textOnPhoto,
          ),
        ),
      ),
    );
  }
}
