import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_secondary_button.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_state.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_picker_sheet.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_thumb.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/story_photos_grid.dart';

/// Lets the user pick a country's cover and swap, remove or add story photos.
class EditStoryPage extends StatelessWidget {
  const EditStoryPage({super.key, required this.code});

  /// ISO code of the country being edited.
  final String code;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<EditStoryCubit, EditStoryState>(
            listenWhen: (_, next) =>
                next is EditStoryLoaded && next.notice != null,
            listener: (context, state) {
              final notice = (state as EditStoryLoaded).notice!;
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(notice)));
            },
            buildWhen: (prev, next) =>
                prev.runtimeType != next.runtimeType ||
                (prev is EditStoryLoaded &&
                    next is EditStoryLoaded &&
                    prev.album != next.album),
            builder: (context, state) => state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const AppLoadingIndicator(),
              loaded: (album, _, _, _, _) => _EditBody(album: album),
              error: (message) => AppErrorWidget(
                message: message,
                onRetry: () => context.read<EditStoryCubit>().load(code),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EditBody extends StatelessWidget {
  const _EditBody({required this.album});

  final CountryAlbum album;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.xl,
        AppSizes.md,
        AppSizes.xl,
        AppSizes.huge,
      ),
      children: [
        _buildTopBar(context),
        const SizedBox(height: AppSizes.xl),
        Text(AppStrings.coverTitle, style: textTheme.titleLarge),
        const SizedBox(height: AppSizes.md),
        SizedBox(
          height: AppSizes.editCoverHeight,
          child: PhotoThumb(
            key: ValueKey(album.coverPhotoId),
            photoId: album.coverPhotoId,
            radius: AppSizes.radiusLg,
          ),
        ),
        const SizedBox(height: AppSizes.md),
        AppSecondaryButton(
          label: AppStrings.changeCover,
          onPressed: () => _pickCover(context),
        ),
        const SizedBox(height: AppSizes.huge),
        ..._buildStorySection(context),
      ],
    );
  }

  List<Widget> _buildStorySection(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cubit = context.read<EditStoryCubit>();
    final story = album.story;
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              AppStrings.storyPhotosTitle,
              style: textTheme.titleLarge,
            ),
          ),
          Text(
            AppStrings.storyPhotoCount(
              story.length,
              GetCountryAlbumUseCase.maxMoments,
            ),
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSizes.xs),
      Text(
        AppStrings.editStoryHint,
        style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
      ),
      const SizedBox(height: AppSizes.md),
      StoryPhotosGrid(
        story: story,
        onReplace: (id) => _pickReplacement(context, id),
        onRemove: cubit.removePhoto,
        onAdd: story.length < GetCountryAlbumUseCase.maxMoments
            ? () => _pickNew(context)
            : null,
      ),
      if (!album.edits.isEmpty) ...[
        const SizedBox(height: AppSizes.xl),
        AppTextButton(label: AppStrings.resetStory, onPressed: cubit.reset),
      ],
    ];
  }

  Widget _buildTopBar(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Semantics(
          button: true,
          label: AppStrings.back,
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: AppSizes.flagBadgeMd,
              height: AppSizes.flagBadgeMd,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                boxShadow: AppShadows.badge,
              ),
              child: const Icon(
                AppIcons.back,
                size: AppSizes.iconMd,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.editStory, style: textTheme.headlineSmall),
              Text(
                '${album.country.flag} ${album.country.name}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Set<String> get _storyIds => {for (final m in album.story) m.photoId};

  Future<void> _pickCover(BuildContext context) async {
    final cubit = context.read<EditStoryCubit>();
    final id = await showPhotoPicker(
      context,
      title: AppStrings.pickCover,
      photos: album.photos,
      selectedId: album.coverPhotoId,
    );
    if (id != null) await cubit.setCover(id);
  }

  Future<void> _pickReplacement(BuildContext context, String oldId) async {
    final cubit = context.read<EditStoryCubit>();
    final id = await showPhotoPicker(
      context,
      title: AppStrings.pickPhoto,
      photos: album.photos,
      takenIds: _storyIds,
    );
    if (id != null) await cubit.replacePhoto(oldId, id);
  }

  Future<void> _pickNew(BuildContext context) async {
    final cubit = context.read<EditStoryCubit>();
    final id = await showPhotoPicker(
      context,
      title: AppStrings.pickPhoto,
      photos: album.photos,
      takenIds: _storyIds,
    );
    if (id != null) await cubit.addPhoto(id);
  }
}
