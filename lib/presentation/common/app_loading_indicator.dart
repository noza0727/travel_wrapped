import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// Standard centered loading spinner.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox.square(
        dimension: AppSizes.iconLg,
        child: CircularProgressIndicator(strokeWidth: AppSizes.progressStroke),
      ),
    );
  }
}
