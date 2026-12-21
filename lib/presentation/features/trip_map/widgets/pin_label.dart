import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_labels.dart';

/// A pin's place name in a white pill, tucked under one side of its photo.
/// Tapping it does what tapping the photo does.
class PinLabel extends StatelessWidget {
  const PinLabel({
    super.key,
    required this.name,
    required this.side,
    required this.onTap,
    this.highlighted = false,
  });

  final String name;
  final PinLabelSide side;
  final VoidCallback onTap;

  /// The pill of the place picked in the list turns yellow, like its row.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final onLeft = side == PinLabelSide.left;
    // The photo is announced already; the name is a bigger tap target.
    return ExcludeSemantics(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(
            onLeft ? MapSizes.pinLabelPadNear : MapSizes.pinLabelPadFar,
            MapSizes.pinLabelPadV,
            onLeft ? MapSizes.pinLabelPadFar : MapSizes.pinLabelPadNear,
            MapSizes.pinLabelPadV,
          ),
          decoration: BoxDecoration(
            color: highlighted ? AppColors.tabSelected : AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            boxShadow: AppShadows.chip,
          ),
          child: Text(
            name,
            maxLines: 1,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
      ),
    );
  }
}
