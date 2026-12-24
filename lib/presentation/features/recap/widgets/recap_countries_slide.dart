import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_country_tags.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_map_card.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// Slide 2: "5 countries", lighting up on a map one by one with their
/// names, and flags under it.
class RecapCountriesSlide extends StatelessWidget {
  const RecapCountriesSlide({
    super.key,
    required this.recap,
    required this.outlines,
    required this.labels,
    required this.progress,
  });

  final TravelRecap recap;
  final List<CountryOutline> outlines;

  /// Where each country's name goes, by country code.
  final Map<String, GeoPoint> labels;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final count = recap.countries.length;
    return RecapStatAndPicture(
      stat: RecapStat(
        number: count,
        numberSize: RecapSizes.numberMd,
        word: RecapStrings.countriesWord(count),
        progress: progress,
        numberColor: AppColors.textPrimary,
        wordColor: AppColors.blueDeep,
        caption: RecapStrings.onYourMap,
        captionColor: AppColors.textTertiary,
      ),
      picture: Padding(
        padding: const EdgeInsets.fromLTRB(
          RecapSizes.screenInset,
          RecapSizes.gap,
          RecapSizes.screenInset,
          0,
        ),
        child: Column(
          children: [
            Expanded(
              child: _RevealMap(
                countries: recap.countries,
                outlines: outlines,
                labels: labels,
                progress: progress,
              ),
            ),
            const SizedBox(height: RecapSizes.gap),
            _Flags(recap: recap, progress: progress),
          ],
        ),
      ),
    );
  }
}

/// The map, filling in visited countries in visit order as the slide plays.
class _RevealMap extends StatefulWidget {
  const _RevealMap({
    required this.countries,
    required this.outlines,
    required this.labels,
    required this.progress,
  });

  final List<Country> countries;
  final List<CountryOutline> outlines;
  final Map<String, GeoPoint> labels;
  final Animation<double> progress;

  @override
  State<_RevealMap> createState() => _RevealMapState();
}

class _RevealMapState extends State<_RevealMap> {
  var _shown = 0;

  @override
  void initState() {
    super.initState();
    widget.progress.addListener(_update);
    _update();
  }

  @override
  void dispose() {
    widget.progress.removeListener(_update);
    super.dispose();
  }

  /// Countries shown so far: all of them by the middle of the slide.
  void _update() {
    final t = (widget.progress.value / (RecapSizes.countUpEnd * 2)).clamp(
      0.0,
      1.0,
    );
    final shown = (widget.countries.length * t).ceil();
    if (shown != _shown) setState(() => _shown = shown);
  }

  @override
  Widget build(BuildContext context) {
    final codes = [for (final c in widget.countries) c.code];
    final visited = codes.toSet();
    final boxes = [
      for (final o in widget.outlines)
        if (visited.contains(o.country.code)) o.box,
    ];
    return RecapMapCard(
      fit: [
        for (final b in boxes) ...[LatLng(b[1], b[0]), LatLng(b[3], b[2])],
      ],
      layers: [
        PolygonLayer(
          polygons: CountryPolygons.world(
            widget.outlines,
            codes.take(_shown).toSet(),
          ),
        ),
        RecapCountryTags(
          countries: widget.countries,
          labels: widget.labels,
          shown: _shown,
        ),
      ],
    );
  }
}

class _Flags extends StatelessWidget {
  const _Flags({required this.recap, required this.progress});

  final TravelRecap recap;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final countries = recap.countries;
    final shown = countries.take(RecapSizes.maxFlags).toList();
    final more = countries.length - shown.length;
    return Wrap(
      spacing: RecapSizes.flagGap,
      runSpacing: RecapSizes.flagGap,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final (i, c) in shown.indexed)
          RecapPopIn(
            progress: progress,
            index: i,
            child: Text(
              c.flag,
              style: textTheme.displayLarge?.copyWith(
                fontSize: RecapSizes.flag,
              ),
            ),
          ),
        if (more > 0)
          Text(
            RecapStrings.moreFlags(more),
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
      ],
    );
  }
}
