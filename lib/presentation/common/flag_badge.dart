import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// White circle holding a flag emoji, e.g. on photo corners and map pins.
class FlagBadge extends StatelessWidget {
  const FlagBadge({
    super.key,
    required this.flag,
    this.size = AppSizes.flagBadgeLg,
    this.emojiSize = AppSizes.flagEmojiLg,
  });

  final String flag;
  final double size;
  final double emojiSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        boxShadow: AppShadows.badge,
      ),
      child: Text(
        flag,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontSize: emojiSize, height: 1),
      ),
    );
  }
}
