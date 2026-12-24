import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_preview.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_thumb.dart';

/// Opens a sheet with all of a country's photos, grouped by day, and
/// returns the ID of the one the user tapped (or `null` if dismissed).
Future<String?> showPhotoPicker(
  BuildContext context, {
  required String title,
  required List<StoryMoment> photos,
  String? selectedId,
  Set<String> takenIds = const {},
}) {
  final cubit = context.read<EditStoryCubit>();
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSizes.radiusLg),
      ),
    ),
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: FractionallySizedBox(
        heightFactor: AppSizes.pickerHeightFraction,
        child: _PhotoPickerSheet(
          title: title,
          photos: photos,
          selectedId: selectedId,
          takenIds: takenIds,
        ),
      ),
    ),
  );
}

class _PhotoPickerSheet extends StatelessWidget {
  const _PhotoPickerSheet({
    required this.title,
    required this.photos,
    required this.selectedId,
    required this.takenIds,
  });

  final String title;
  final List<StoryMoment> photos;
  final String? selectedId;

  /// Photos that can't be picked again, e.g. already in the story.
  final Set<String> takenIds;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        const SizedBox(height: AppSizes.md),
        Container(
          width: AppSizes.sheetHandleWidth,
          height: AppSizes.sheetHandleHeight,
          decoration: BoxDecoration(
            color: AppColors.handle,
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
          ),
        ),
        const SizedBox(height: AppSizes.md),
        Text(title, style: textTheme.headlineSmall),
        const SizedBox(height: AppSizes.xs),
        Text(
          context.l10n.pickerHint,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSizes.sm),
        Expanded(
          child: CustomScrollView(
            slivers: [
              for (final day in _byDay(photos)) ..._buildDay(context, day),
              const SliverToBoxAdapter(child: SizedBox(height: AppSizes.xl)),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildDay(BuildContext context, List<StoryMoment> day) => [
    SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.xl,
        AppSizes.lg,
        AppSizes.xl,
        AppSizes.sm,
      ),
      sliver: SliverToBoxAdapter(
        child: Text(
          context.l10n.dayWithWeekday(day.first.takenAt),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    ),
    SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: AppSizes.editGridColumns,
          mainAxisSpacing: AppSizes.sm,
          crossAxisSpacing: AppSizes.sm,
        ),
        itemCount: day.length,
        itemBuilder: (context, i) {
          final photo = day[i];
          final id = photo.photoId;
          final unavailable = id == selectedId
              ? context.l10n.currentCover
              : takenIds.contains(id)
              ? context.l10n.alreadyInStory
              : null;
          return PhotoThumb(
            key: ValueKey(id),
            photoId: id,
            selected: id == selectedId,
            dimmed: takenIds.contains(id),
            onTap: unavailable == null
                ? () => Navigator.of(context).pop(id)
                : null,
            onLongPress: () async {
              final navigator = Navigator.of(context);
              final use = await showPhotoPreview(
                context,
                photo: photo,
                unavailable: unavailable,
              );
              if (use) navigator.pop(id);
            },
          );
        },
      ),
    ),
  ];

  static List<List<StoryMoment>> _byDay(List<StoryMoment> photos) {
    final days = <List<StoryMoment>>[];
    for (final p in photos) {
      final last = days.isEmpty ? null : days.last.last.takenAt;
      if (last != null && GetCountryAlbumUseCase.isSameDay(last, p.takenAt)) {
        days.last.add(p);
      } else {
        days.add([p]);
      }
    }
    return days;
  }
}
