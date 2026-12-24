import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';

/// A [FlutterMap] child: a flag-and-name tag on each of [countries] at its
/// spot in [labels]. The first [shown] pop in; the rest wait. A tag that
/// would cover another moves up or down to a free spot.
class RecapCountryTags extends StatelessWidget {
  const RecapCountryTags({
    super.key,
    required this.countries,
    required this.labels,
    required this.shown,
  });

  final List<Country> countries;
  final Map<String, GeoPoint> labels;
  final int shown;

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    final style = _NameTag.styleOf(context);
    final scaler = MediaQuery.textScalerOf(context);
    final bounds = Offset.zero & camera.size;
    final placed = <Rect>[];
    final tags = <Widget>[];
    for (final (i, country) in countries.indexed) {
      final point = labels[country.code];
      if (point == null) continue;
      final size = _NameTag.measure(country, style, scaler);
      final rect = _freeSpot(
        Rect.fromCenter(
          center: camera.latLngToScreenOffset(point.latLng),
          width: size.width,
          height: size.height,
        ),
        placed,
        bounds,
      );
      placed.add(rect);
      tags.add(
        Positioned.fromRect(
          key: ValueKey(country.code),
          rect: rect,
          child: AnimatedScale(
            scale: i < shown ? 1 : 0,
            duration: const Duration(
              milliseconds: RecapSizes.countryLabelPopMs,
            ),
            curve: Curves.easeOutBack,
            child: _NameTag(country: country, style: style),
          ),
        ),
      );
    }
    return SizedBox.expand(
      child: Stack(clipBehavior: Clip.none, children: tags),
    );
  }

  /// [rect], or the nearest spot above or below it that covers no tag in
  /// [placed] and stays inside [bounds]. Falls back to [rect].
  static Rect _freeSpot(Rect rect, List<Rect> placed, Rect bounds) {
    final step = rect.height + RecapSizes.countryLabelGap;
    for (var i = 0; i <= RecapSizes.countryLabelTries * 2; i++) {
      final away = (i + 1) ~/ 2 * step * (i.isOdd ? -1 : 1);
      final spot = rect.shift(Offset(0, away));
      final inside = spot.top >= bounds.top && spot.bottom <= bounds.bottom;
      if (inside && !placed.any(spot.overlaps)) return spot;
    }
    return rect;
  }
}

/// A small white pill with the country's flag and name.
class _NameTag extends StatelessWidget {
  const _NameTag({required this.country, required this.style});

  final Country country;
  final TextStyle? style;

  static const _padding = EdgeInsets.symmetric(
    horizontal: RecapSizes.countryLabelPaddingH,
    vertical: RecapSizes.countryLabelPaddingV,
  );

  static TextStyle? styleOf(BuildContext context) =>
      Theme.of(context).textTheme.labelMedium
          ?.copyWith(color: AppColors.textPrimary);

  static String _text(Country c) => RecapStrings.countryTag(c.flag, c.name);

  /// The tag's size, capped at [RecapSizes.countryLabelWidth].
  static Size measure(Country country, TextStyle? style, TextScaler scaler) {
    final painter = TextPainter(
      text: TextSpan(text: _text(country), style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout(maxWidth: RecapSizes.countryLabelWidth - _padding.horizontal);
    final size = painter.size;
    painter.dispose();
    return Size(
      size.width + _padding.horizontal,
      size.height + _padding.vertical,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RecapSizes.chipRadius),
        boxShadow: AppShadows.chip,
      ),
      child: Padding(
        padding: _padding,
        child: Text(
          _text(country),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        ),
      ),
    );
  }
}
