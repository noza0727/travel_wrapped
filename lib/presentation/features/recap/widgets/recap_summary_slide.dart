import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_summary_card.dart';

/// Last slide: the share card over the night photo wall (see
/// RecapSummaryBackdrop), then share and back.
class RecapSummarySlide extends StatelessWidget {
  const RecapSummarySlide({
    super.key,
    required this.recap,
    required this.photos,
    required this.progress,
    required this.onShare,
    required this.onBack,
  });

  final TravelRecap recap;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;
  final VoidCallback onShare;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: RecapSizes.screenInset),
      child: Column(
        children: [
          const SizedBox(height: RecapSizes.numberTopClear),
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: RecapSizes.summaryWidth,
                  child: RecapSummaryCard(
                    recap: recap,
                    favePhoto: photos[recap.favorite?.photoId],
                    progress: progress,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: RecapSizes.gapLg),
          AppPrimaryButton(label: RecapStrings.share, onPressed: onShare),
          const SizedBox(height: AppSizes.sm),
          TextButtonTheme(
            data: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textOnPhoto,
              ),
            ),
            child: AppTextButton(label: RecapStrings.back, onPressed: onBack),
          ),
        ],
      ),
    );
  }
}
