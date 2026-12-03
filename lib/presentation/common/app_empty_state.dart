import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';

/// Standard empty state: a friendly emoji and a short message.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.message,
    this.emoji = AppStrings.emptyEmoji,
  });

  final String message;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.screenGutter),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              emoji,
              style: textTheme.displayLarge?.copyWith(
                fontSize: AppSizes.emojiHero,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              message,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
