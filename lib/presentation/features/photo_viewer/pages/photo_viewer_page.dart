import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/photo_round_button.dart';
import 'package:travel_wrapped/presentation/common/swipe_down_to_dismiss.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_state.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/widgets/photo_in_cloud_message.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/widgets/viewer_pin_button.dart';

/// What the photo viewer opens with: one place's photos, the first one
/// shown, the title above them (the place name) and its map pin photo.
typedef PhotoViewerArgs = ({
  List<String> photoIds,
  int index,
  String title,
  String pinPhotoId,
});

/// Full-screen photos to swipe through sideways; pull down or tap the
/// close button to go back. The pin button shows the photo on screen on
/// the place's map pin.
class PhotoViewerPage extends StatefulWidget {
  const PhotoViewerPage({super.key, required this.title});

  final String title;

  @override
  State<PhotoViewerPage> createState() => _PhotoViewerPageState();
}

class _PhotoViewerPageState extends State<PhotoViewerPage> {
  late final _pages = PageController(
    initialPage: context.read<PhotoViewerCubit>().state.index,
  );

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _close() {
    if (context.canPop()) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnDark,
      child: Scaffold(
        // See-through so the map shows while the photo is pulled down.
        backgroundColor: AppColors.scrimClear,
        body: SwipeDownToDismiss(
          onDismiss: _close,
          child: ColoredBox(
            color: AppColors.storyBackground,
            child: Stack(
              children: [
                BlocConsumer<PhotoViewerCubit, PhotoViewerState>(
                  listenWhen: (_, next) => next.notice != null,
                  listener: (context, state) => ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(content: Text(state.notice!))),
                  buildWhen: (prev, next) =>
                      prev.photoIds != next.photoIds ||
                      prev.images != next.images ||
                      prev.failed != next.failed ||
                      prev.inCloud != next.inCloud,
                  builder: (context, state) => switch (state) {
                    PhotoViewerShowing() => PageView.builder(
                      controller: _pages,
                      itemCount: state.photoIds.length,
                      onPageChanged: context.read<PhotoViewerCubit>().show,
                      itemBuilder: (_, i) => _buildPhoto(state, i),
                    ),
                  },
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.storyHeaderInset,
                      AppSizes.storyHeaderTop,
                      AppSizes.storyHeaderInset,
                      0,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: AppColors.textOnPhoto),
                          ),
                        ),
                        const SizedBox(width: AppSizes.storyHeaderGap),
                        const ViewerPinButton(),
                        const SizedBox(width: AppSizes.storyHeaderGap),
                        PhotoRoundButton(
                          icon: AppIcons.close,
                          label: AppStrings.storyClose,
                          onTap: _close,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoto(PhotoViewerShowing state, int i) {
    final id = state.photoIds[i];
    final bytes = state.images[id];
    if (bytes != null) {
      return InteractiveViewer(
        maxScale: AppSizes.photoZoomMax,
        // Fills the screen whatever the photo's size, keeping its shape.
        child: SizedBox.expand(
          child: Image.memory(
            bytes,
            fit: BoxFit.contain,
            gaplessPlayback: true,
          ),
        ),
      );
    }
    if (state.inCloud.contains(id)) return const PhotoInCloudMessage();
    if (state.failed.contains(id)) {
      return Center(
        child: Text(
          AppStrings.photoUnavailable,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.textOnPhoto),
        ),
      );
    }
    return const AppLoadingIndicator();
  }
}
