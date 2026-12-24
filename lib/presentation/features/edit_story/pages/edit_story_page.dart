import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/presentation/common/app_back_button.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_secondary_button.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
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
                ..showSnackBar(
                  SnackBar(content: Text(notice.text(context.l10n))),
                );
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
              error: (failure) => AppErrorWidget(
                message: failure.text(context.l10n),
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
        Text(context.l10n.coverTitle, style: textTheme.titleLarge),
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
          label: context.l10n.changeCover,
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
              context.l10n.storyPhotosTitle,
              style: textTheme.titleLarge,
            ),
          ),
          Text(
            context.l10n.storyPhotoCount(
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
        context.l10n.editStoryHint,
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
        AppTextButton(label: context.l10n.resetStory, onPressed: cubit.reset),
      ],
    ];
  }

  Widget _buildTopBar(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        const AppBackButton(),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.editStory, style: textTheme.headlineSmall),
              Text(
                '${album.country.flag} ${album.country.nameIn(context.l10n)}',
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
      title: context.l10n.pickCover,
      photos: album.photos,
      selectedId: album.coverPhotoId,
    );
    if (id != null) await cubit.setCover(id);
  }

  Future<void> _pickReplacement(BuildContext context, String oldId) async {
    final cubit = context.read<EditStoryCubit>();
    final id = await showPhotoPicker(
      context,
      title: context.l10n.pickPhoto,
      photos: album.photos,
      takenIds: _storyIds,
    );
    if (id != null) await cubit.replacePhoto(oldId, id);
  }

  Future<void> _pickNew(BuildContext context) async {
    final cubit = context.read<EditStoryCubit>();
    final id = await showPhotoPicker(
      context,
      title: context.l10n.pickPhoto,
      photos: album.photos,
      takenIds: _storyIds,
    );
    if (id != null) await cubit.addPhoto(id);
  }
}
