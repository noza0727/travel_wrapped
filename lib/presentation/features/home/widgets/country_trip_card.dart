import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/flag_badge.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';

/// Big photo card for one visited country: flag, name, dates, days, photos.
class CountryTripCard extends StatefulWidget {
  const CountryTripCard({
    super.key,
    required this.trip,
    required this.cover,
    this.onTap,
    this.onLongPress,
  });

  final CountryVisit trip;

  /// Cover photo bytes, or `null` while it loads.
  final Uint8List? cover;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  State<CountryTripCard> createState() => _CountryTripCardState();
}

class _CountryTripCardState extends State<CountryTripCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap != null && _pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: widget.onTap != null,
      child: GestureDetector(
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: widget.onTap,
        onLongPress: widget.onLongPress == null
            ? null
            : () {
                _setPressed(false);
                widget.onLongPress!();
              },
        child: AnimatedScale(
          scale: _pressed ? AppSizes.tripPressedScale : 1,
          duration: const Duration(milliseconds: AppSizes.pressDurationMs),
          child: Container(
            height: AppSizes.tripCardHeight,
            decoration: BoxDecoration(
              color: AppColors.photoPlaceholder,
              borderRadius: BorderRadius.circular(AppSizes.radiusXl),
              boxShadow: AppShadows.tripCard,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _buildCover(),
                const _Scrim(),
                _buildHeader(context),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCover() {
    final cover = widget.cover;
    if (cover == null) return const SizedBox.shrink();
    return Image.memory(
      cover,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final trip = widget.trip;
    return Positioned(
      top: AppSizes.tripCardHeaderInset,
      left: AppSizes.tripCardHeaderInset,
      right: AppSizes.tripCardHeaderInset,
      child: Row(
        children: [
          FlagBadge(
            flag: trip.country.flag,
            size: AppSizes.flagBadgeXl,
            emojiSize: AppSizes.flagEmojiXl,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.country.nameIn(context.l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.headlineLarge?.copyWith(
                    color: AppColors.textOnPhoto,
                    height: 1,
                  ),
                ),
                const SizedBox(height: AppSizes.tripCardSubtitleTop),
                Text(
                  context.l10n.dateRange(trip.firstTakenAt, trip.lastTakenAt),
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.textOnPhoto,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    const pillPadding = EdgeInsets.symmetric(
      horizontal: AppSizes.tripPillPaddingH,
      vertical: AppSizes.tripPillPaddingV,
    );
    return Positioned(
      left: AppSizes.tripCardFooterInset,
      right: AppSizes.tripCardFooterInset,
      bottom: AppSizes.tripCardFooterInset,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Wraps to a second line when numbers or text size get large.
          Expanded(
            child: Wrap(
              spacing: AppSizes.sm,
              runSpacing: AppSizes.sm,
              children: [
                AppPill(
                  label: '☀️ ${context.l10n.days(widget.trip.dayCount)}',
                  color: AppColors.surfaceOnPhoto,
                  shadows: const [],
                  padding: pillPadding,
                  compact: true,
                ),
                AppPill(
                  label: '📸 ${context.l10n.photos(widget.trip.photoCount)}',
                  color: AppColors.surfaceOnPhoto,
                  shadows: const [],
                  padding: pillPadding,
                  compact: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          Container(
            width: AppSizes.tripPlayButton,
            height: AppSizes.tripPlayButton,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              AppIcons.play,
              size: AppSizes.iconLg,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Dark at the top and bottom so the white text stays readable.
class _Scrim extends StatelessWidget {
  const _Scrim();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.scrimTop,
            AppColors.scrimClear,
            AppColors.scrimClear,
            AppColors.scrimBottom,
          ],
          stops: [0, AppSizes.tripScrimClearFrom, AppSizes.tripScrimClearTo, 1],
        ),
      ),
    );
  }
}
