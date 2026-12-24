import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';

/// Laid-out text of one map name: a halo under the letters, so names read
/// over borders and rivers.
class LabelText {
  LabelText(this.text, this.halo);

  final TextPainter text;
  final TextPainter halo;

  Size get size => text.size;

  void paint(Canvas canvas, Offset topLeft) {
    halo.paint(canvas, topLeft);
    text.paint(canvas, topLeft);
  }

  void dispose() {
    text.dispose();
    halo.dispose();
  }
}

/// The look of each kind of map name, from the app's text theme: quiet
/// atlas colors, so trips stay the focus. Visited countries are bolder.
class MapLabelStyles {
  MapLabelStyles(TextTheme theme, this.scaler, this.l10n)
    : _base = theme.labelSmall ?? const TextStyle();

  final TextStyle _base;
  final TextScaler scaler;

  /// The language names are written in.
  final AppLocalizations l10n;

  /// Lays out [label]'s name. Dispose the result when done.
  LabelText layout(MapLabel label, {required bool visited}) {
    final style = _style(label.kind, visited: visited);
    final name = label.nameIn(l10n);
    final text = switch (label.kind) {
      MapLabelKind.country || MapLabelKind.ocean => name.toUpperCase(),
      _ => name,
    };
    final halo = style.copyWith(
      color: null,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = MapSizes.labelHalo
        ..strokeJoin = StrokeJoin.round
        ..color = _haloColor(label.kind),
    );
    return LabelText(_painter(text, style), _painter(text, halo));
  }

  TextPainter _painter(String text, TextStyle style) => TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textAlign: TextAlign.center,
    textScaler: scaler,
    maxLines: 2,
  )..layout(maxWidth: MapSizes.labelMaxWidth);

  TextStyle _style(MapLabelKind kind, {required bool visited}) =>
      switch (kind) {
        MapLabelKind.ocean => _base.copyWith(
          fontSize: MapSizes.oceanLabelSize,
          fontWeight: FontWeight.w700,
          fontStyle: FontStyle.italic,
          letterSpacing: MapSizes.oceanLabelSpacing,
          color: AppColors.mapLabelWater,
        ),
        MapLabelKind.sea || MapLabelKind.lake => _base.copyWith(
          fontSize: MapSizes.waterLabelSize,
          fontWeight: FontWeight.w600,
          fontStyle: FontStyle.italic,
          color: AppColors.mapLabelWater,
        ),
        MapLabelKind.country => _base.copyWith(
          fontSize: MapSizes.countryLabelSize,
          fontWeight: visited ? FontWeight.w900 : FontWeight.w700,
          letterSpacing: MapSizes.countryLabelSpacing,
          color: visited
              ? AppColors.mapLabelVisited
              : AppColors.mapLabelCountry,
        ),
        MapLabelKind.capital => _base.copyWith(
          fontSize: MapSizes.capitalLabelSize,
          fontWeight: FontWeight.w800,
          color: AppColors.mapLabelCity,
        ),
        MapLabelKind.city => _base.copyWith(
          fontSize: MapSizes.cityLabelSize,
          fontWeight: FontWeight.w700,
          color: AppColors.mapLabelCity,
        ),
      };

  static Color _haloColor(MapLabelKind kind) => switch (kind) {
    MapLabelKind.ocean ||
    MapLabelKind.sea ||
    MapLabelKind.lake => AppColors.mapWater,
    _ => AppColors.mapLand,
  };
}
