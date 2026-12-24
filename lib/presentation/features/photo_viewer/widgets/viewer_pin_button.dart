import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/presentation/common/photo_round_button.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';

/// Pins the photo on screen to the place's map pin; filled when it already
/// is the pin photo.
class ViewerPinButton extends StatelessWidget {
  const ViewerPinButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isPin = context.select<PhotoViewerCubit, bool>((c) {
      final s = c.state;
      return s.photoIds[s.index] == s.pinPhotoId;
    });
    return PhotoRoundButton(
      icon: isPin ? AppIcons.pin : AppIcons.pinOutline,
      label: isPin ? context.l10n.onTheMap : context.l10n.usePinPhoto,
      onTap: isPin
          ? () {}
          : () => context.read<PhotoViewerCubit>().usePinPhoto(),
    );
  }
}
