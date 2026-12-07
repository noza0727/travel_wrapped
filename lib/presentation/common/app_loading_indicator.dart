import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// Standard centered loading spinner.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({super.key, this.color});

  /// Spinner color; the theme's primary color when `null`, e.g. white on
  /// photos.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: AppSizes.iconLg,
        child: CircularProgressIndicator(
          strokeWidth: AppSizes.progressStroke,
          color: color,
        ),
      ),
    );
  }
}
