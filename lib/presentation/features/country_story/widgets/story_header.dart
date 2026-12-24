import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/presentation/common/flag_badge.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/common/photo_round_button.dart';

/// Story top bar: flag, country name, edit and close buttons.
class StoryHeader extends StatelessWidget {
  const StoryHeader({
    super.key,
    required this.story,
    required this.onEdit,
    required this.onClose,
  });

  final CountryStory story;
  final VoidCallback onEdit;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FlagBadge(
          flag: story.country.flag,
          size: AppSizes.flagBadgeMd,
          emojiSize: AppSizes.flagEmojiMd,
        ),
        const SizedBox(width: AppSizes.storyHeaderGap),
        Expanded(
          child: Text(
            story.country.nameIn(context.l10n),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: AppColors.textOnPhoto),
          ),
        ),
        const SizedBox(width: AppSizes.storyHeaderGap),
        PhotoRoundButton(
          icon: AppIcons.edit,
          label: context.l10n.editStory,
          onTap: onEdit,
        ),
        const SizedBox(width: AppSizes.storyHeaderGap),
        PhotoRoundButton(
          icon: AppIcons.close,
          label: context.l10n.close,
          onTap: onClose,
        ),
      ],
    );
  }
}
