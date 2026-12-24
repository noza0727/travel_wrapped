import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';

class FoundCountryChips extends StatelessWidget {
  const FoundCountryChips({super.key, required this.found});

  final List<FoundCountry> found;

  @override
  Widget build(BuildContext context) {
    // A plain scroll view (not a lazy list) builds every chip once, so chips
    // scrolled back into view don't replay their pop-in.
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenGutter),
        child: Column(
          children: [
            for (final item in found)
              Padding(
                key: ValueKey(item.country.code),
                padding: const EdgeInsets.only(bottom: AppSizes.md),
                child: _PopIn(
                  child: AppPill(
                    label: context.l10n.countryFound(
                      item.country.flag,
                      item.country.nameIn(context.l10n),
                    ),
                    shadows: AppShadows.chip,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.loadingChipPaddingH,
                      vertical: AppSizes.loadingChipPaddingV,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Fades, rises and springs a child in once, when first built.
class _PopIn extends StatelessWidget {
  const _PopIn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: AppSizes.popInDurationMs),
      curve: Curves.easeOutBack,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * AppSizes.popInOffset),
          child: Transform.scale(
            scale: AppSizes.popInScale + (1 - AppSizes.popInScale) * t,
            child: child,
          ),
        ),
      ),
      child: child,
    );
  }
}
