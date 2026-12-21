/// Paths of bundled non-image assets.
class AppAssets {
  AppAssets._();

  /// Natural Earth 1:50m country borders (public domain), compacted.
  static const countryBorders = 'assets/geo/countries.json';

  /// Natural Earth names, rivers and lakes for the Map tab (public domain),
  /// built by `tool/geo/build_map_details.py`.
  static const mapDetails = 'assets/geo/map_details.json';
}
