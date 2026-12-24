import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';

/// What the user picked in the pin photo menu.
enum PinPhotoAction { use, automatic }

/// Opens a small sheet for a long-pressed photo: show it on the map, or
/// go back to the automatic pick. Offers only what would change something.
Future<PinPhotoAction?> showPinPhotoMenu(
  BuildContext context, {
  required bool isPin,
  required bool pinChosen,
}) {
  return showModalBottomSheet<PinPhotoAction>(
    context: context,
    useSafeArea: true,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSizes.radiusLg),
      ),
    ),
    builder: (context) {
      final textTheme = Theme.of(context).textTheme;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.lg,
                0,
                AppSizes.lg,
                AppSizes.sm,
              ),
              child: Text(
                context.l10n.pinPhotoMenuTitle,
                style: textTheme.titleMedium,
              ),
            ),
            if (!isPin)
              _item(
                context,
                AppIcons.pin,
                context.l10n.usePinPhoto,
                PinPhotoAction.use,
              ),
            if (pinChosen)
              _item(
                context,
                AppIcons.automatic,
                context.l10n.useAutomaticPin,
                PinPhotoAction.automatic,
              ),
          ],
        ),
      );
    },
  );
}

Widget _item(
  BuildContext context,
  IconData icon,
  String label,
  PinPhotoAction action,
) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
    leading: Icon(icon, color: AppColors.textPrimary),
    title: Text(label, style: Theme.of(context).textTheme.bodyLarge),
    onTap: () => Navigator.of(context).pop(action),
  );
}
