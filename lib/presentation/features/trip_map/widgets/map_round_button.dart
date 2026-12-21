import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// Round icon button on the Map tab, e.g. back to all trips and close.
class MapRoundButton extends StatelessWidget {
  const MapRoundButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.surface,
    this.shadows = AppShadows.pill,
  });

  final IconData icon;

  /// Spoken by screen readers.
  final String label;
  final VoidCallback onTap;
  final Color color;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: MapSizes.backButton,
          height: MapSizes.backButton,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: shadows,
          ),
          child: Icon(
            icon,
            size: AppSizes.iconMd,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
