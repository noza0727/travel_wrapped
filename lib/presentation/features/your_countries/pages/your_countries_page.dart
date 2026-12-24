import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_cubit.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_state.dart';
import 'package:travel_wrapped/presentation/features/your_countries/widgets/home_confirm_card.dart';
import 'package:travel_wrapped/presentation/features/your_countries/widgets/place_choice_row.dart';

/// Lets the user confirm home and pick which countries count as trips.
class YourCountriesPage extends StatelessWidget {
  const YourCountriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<YourCountriesCubit, YourCountriesState>(
            listenWhen: (_, next) =>
                next is YourCountriesLoaded && next.notice != null,
            listener: (context, state) {
              final notice = (state as YourCountriesLoaded).notice!;
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(notice.text(context.l10n))),
                );
            },
            builder: (context, state) => state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const AppLoadingIndicator(),
              loaded:
                  (home, visits, preferences, thumbnails, outlines, busy, _) =>
                      _ChoicesBody(
                        home: home,
                        visits: visits,
                        preferences: preferences,
                        thumbnails: thumbnails,
                        outlines: outlines,
                        savingHome: busy,
                      ),
              error: (failure) => AppErrorWidget(
                message: failure.text(context.l10n),
                onRetry: () => context.go(AppRoutes.loading),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChoicesBody extends StatelessWidget {
  const _ChoicesBody({
    required this.home,
    required this.visits,
    required this.preferences,
    required this.thumbnails,
    required this.outlines,
    required this.savingHome,
  });

  final HomeArea? home;
  final List<CountryVisit> visits;
  final TripPreferences preferences;
  final Map<String, Uint8List> thumbnails;
  final List<CountryOutline> outlines;
  final bool savingHome;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.xl,
              AppSizes.xl,
              AppSizes.xl,
              AppSizes.xxl,
            ),
            children: [
              ..._buildHeader(context),
              _buildHomeCard(context),
              const SizedBox(height: AppSizes.md),
              ..._buildRows(context),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenGutter,
            0,
            AppSizes.screenGutter,
            AppSizes.lg,
          ),
          child: AppPrimaryButton(
            label: context.l10n.looksGood,
            onPressed: () => context.go(AppRoutes.home),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return [
      Text(context.l10n.yourCountriesTitle, style: textTheme.displaySmall),
      const SizedBox(height: AppSizes.sm),
      Text(
        context.l10n.yourCountriesSubtitle,
        style: textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
      ),
      const SizedBox(height: AppSizes.xl),
    ];
  }

  Widget _buildHomeCard(BuildContext context) => HomeConfirmCard(
    home: home,
    preferences: preferences,
    outlines: outlines,
    thumbnail: switch (home?.coverPhotoId) {
      final id? => thumbnails[id],
      null => null,
    },
    busy: savingHome,
    onConfirm: () => context.read<YourCountriesCubit>().confirmHome(),
    onNoHome: () => context.read<YourCountriesCubit>().chooseNoHome(),
    onPickOnMap: () async {
      final saved = await context.push<bool>(AppRoutes.pickHome);
      if (saved == true && context.mounted) {
        await context.read<YourCountriesCubit>().homePicked();
      }
    },
  );

  List<Widget> _buildRows(BuildContext context) {
    final cubit = context.read<YourCountriesCubit>();
    final home = this.home;
    final rows = [
      if (home != null)
        PlaceChoiceRow(
          key: const ValueKey('home'),
          title: context.l10n.aroundHome,
          meta: context.l10n.homeMeta(
            home.country.flag,
            home.country.nameIn(context.l10n),
            home.photoCount,
          ),
          included: preferences.includeHome,
          thumbnail: switch (home.coverPhotoId) {
            final id? => thumbnails[id],
            null => null,
          },
          onTap: cubit.toggleHome,
        ),
      for (final visit in visits)
        PlaceChoiceRow(
          key: ValueKey(visit.country.code),
          title: '${visit.country.nameIn(context.l10n)} ${visit.country.flag}',
          meta: context.l10n.visitMeta(
            visit.dayCount,
            visit.photoCount,
            domestic: visit.country == home?.country,
          ),
          hint: visit.looksLikeLayover ? context.l10n.layoverHint : null,
          included: preferences.includes(visit),
          thumbnail: thumbnails[visit.coverPhotoId],
          onTap: () => cubit.toggleCountry(visit),
        ),
    ];
    return [
      for (final row in rows) ...[row, const SizedBox(height: AppSizes.md)],
    ];
  }
}
