import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/pages/photo_viewer_page.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_state.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/gallery_header.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/gallery_thumb.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/pin_photo_menu.dart';

/// What the gallery opens with: the place's photos, the one picked for its
/// map pin automatically, its name and a line under it (e.g.
/// "Mar 1–4 · 12 photos").
typedef PlaceGalleryArgs = ({
  List<String> photoIds,
  String automaticPinId,
  String title,
  String subtitle,
});

/// Every photo of one place in a grid; tapping one opens it full screen,
/// where you can swipe through the rest. The place's map pin photo sits
/// beside its name; long-press any photo to show it on the map instead.
class PlaceGalleryPage extends StatelessWidget {
  const PlaceGalleryPage({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: BlocListener<PlaceGalleryCubit, PlaceGalleryState>(
            listenWhen: (_, next) => next.notice != null,
            listener: (context, state) =>
                _notify(context, state.notice!.text(context.l10n)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSizes.lg,
                    AppSizes.md,
                    AppSizes.lg,
                    AppSizes.md,
                  ),
                  child: GalleryHeader(
                    title: title,
                    subtitle: subtitle,
                    onPinTap: () => _openPin(context),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<PlaceGalleryCubit, PlaceGalleryState>(
                    buildWhen: (prev, next) => prev.photoIds != next.photoIds,
                    builder: (context, state) => switch (state) {
                      PlaceGalleryShowing(:final photoIds) => _buildGrid(
                        context,
                        photoIds,
                      ),
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, List<String> photoIds) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSizes.lg,
        0,
        AppSizes.lg,
        AppSizes.lg + bottom,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: AppSizes.editGridColumns,
        mainAxisSpacing: AppSizes.galleryGap,
        crossAxisSpacing: AppSizes.galleryGap,
      ),
      itemCount: photoIds.length,
      itemBuilder: (context, i) => GalleryThumb(
        key: ValueKey(photoIds[i]),
        photoId: photoIds[i],
        place: title,
        number: i + 1,
        onTap: () => _openViewer(context, i),
        onLongPress: () => _openMenu(context, photoIds[i]),
      ),
    );
  }

  /// Opens the photos full screen at [index]; the viewer may change the
  /// pin photo, so it is read again on the way back.
  Future<void> _openViewer(BuildContext context, int index) async {
    final cubit = context.read<PlaceGalleryCubit>();
    // Typed, so it matches what the viewer route reads back.
    final PhotoViewerArgs args = (
      photoIds: cubit.state.photoIds,
      index: index,
      title: title,
      pinPhotoId: cubit.state.pinPhotoId,
    );
    await context.push(AppRoutes.photos, extra: args);
    await cubit.loadPin();
  }

  void _openPin(BuildContext context) {
    final state = context.read<PlaceGalleryCubit>().state;
    final index = state.photoIds.indexOf(state.pinPhotoId);
    if (index >= 0) _openViewer(context, index);
  }

  Future<void> _openMenu(BuildContext context, String photoId) async {
    HapticFeedback.selectionClick();
    final cubit = context.read<PlaceGalleryCubit>();
    final isPin = cubit.state.pinPhotoId == photoId;
    if (isPin && !cubit.state.pinChosen) {
      // Already the automatic pick: nothing to change.
      return _notify(context, context.l10n.onTheMap);
    }
    final action = await showPinPhotoMenu(
      context,
      isPin: isPin,
      pinChosen: cubit.state.pinChosen,
    );
    switch (action) {
      case PinPhotoAction.use:
        await cubit.usePinPhoto(photoId);
      case PinPhotoAction.automatic:
        await cubit.useAutomatic();
      case null:
        break;
    }
  }

  void _notify(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
