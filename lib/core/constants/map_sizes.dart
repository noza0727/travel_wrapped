/// Sizes for the Map tab's trip routes, from the design's "Trip route map"
/// rules. Lengths are logical pixels unless noted.
class MapSizes {
  MapSizes._();

  // Camera
  /// Side padding when fitting the camera to every trip.
  static const fitPaddingSide = 40.0;

  /// Extra top padding below the summary pill.
  static const fitPaddingTop = 120.0;

  /// Gap kept between the lowest stop and the trips sheet.
  static const fitPaddingAboveSheet = 24.0;
  static const minZoom = 1.0;
  static const maxZoom = 12.0;

  /// The fit never zooms in further than this (e.g. a single stop).
  static const fitMaxZoom = 6.0;

  // Scale of routes with zoom: [routeScaleMin] when zoomed out to
  // [routeScaleFromZoom], growing to [routeScaleMax] at [routeScaleToZoom].
  static const routeScaleMin = 0.8;
  static const routeScaleMax = 1.25;
  static const routeScaleFromZoom = 2.5;
  static const routeScaleToZoom = 6.0;

  // Legs
  /// Bend of a leg as a share of its length.
  static const flightCurve = 0.24;
  static const roadCurve = 0.06;

  /// Extra bend for each repeat of the same leg, so they fan out.
  static const repeatCurve = 0.1;

  /// Legs closer than this at both ends count as the same leg.
  static const repeatSnap = 3.0;

  /// Flight ribbons taper from [flightWidthStart] to [flightWidthEnd].
  static const flightWidthStart = 1.2;
  static const flightWidthEnd = 6.5;

  /// Segments used to draw one ribbon edge.
  static const ribbonSegments = 24;
  static const ribbonShadowY = 2.0;
  static const ribbonShadowBlur = 1.6;

  /// Ribbons longer than this get an unblurred shadow: a blur needs an
  /// offscreen texture as big as the ribbon, and GPUs cap those at 16384.
  static const maxBlurredRibbon = 2048.0;

  /// Legs and beads this far outside the screen are still drawn, so wide
  /// ribbons and stops don't pop at the edges.
  static const offscreenMargin = 64.0;

  /// The direction chevron sits this far along a flight.
  static const chevronAt = 0.62;
  static const chevronSize = 4.0;
  static const chevronStroke = 2.4;

  /// Road legs: colored beads every [roadDotGap] over white beads.
  static const roadDot = 5.0;
  static const roadDotUnder = 7.5;
  static const roadDotGap = 10.0;

  /// Points sampled along a curve to space road beads evenly.
  static const curveSamples = 64;

  /// The departure leg fades in from nothing at home to [departureOpacity]
  /// at [departureFadeTo] of its length, so home never shows as a point.
  static const departureFadeTo = 0.22;
  static const departureOpacity = 0.9;

  /// Where the middle color of an ordinary leg's gradient sits.
  static const legGradientMiddle = 0.5;

  /// A trip's first point starts this far from its tint to its color.
  static const rampTintStart = 0.35;

  // Stops
  /// Stop radius: [stopRadius] + [stopRadiusPerDay] × days, up to
  /// [stopMaxDays] days.
  static const stopRadius = 4.0;
  static const stopRadiusPerDay = 0.75;
  static const stopMaxDays = 8;

  /// The last stop of a trip is this much bigger, with a white center.
  static const lastStopExtra = 2.0;

  /// White center of the last stop, as a share of its radius.
  static const lastStopCenter = 0.38;
  static const stopRing = 2.6;
  static const stopShadowY = 2.0;
  static const stopShadowBlur = 2.0;

  /// Radius of a layover dot.
  static const layoverDot = 2.4;

  // Photo pins
  static const pin = 34.0;
  static const pinRing = 3.0;
  static const pinOutline = 2.0;
  static const pinShadowY = 6.0;
  static const pinShadowBlur = 14.0;

  /// Pins closer than this on screen stack: newest on top.
  static const pinStackDistance = 60.0;

  /// The photo behind a stack is turned this much (radians, ~10°) and
  /// shifted by [pinStackShift].
  static const pinStackTurn = 0.1745;
  static const pinStackShift = 6.0;

  /// A pin right of this share of the map width puts its name on the left.
  static const pinLabelFlip = 0.69;

  /// The name pill tucks this far under the photo.
  static const pinLabelTuck = 4.0;
  static const pinLabelPadNear = 10.0;
  static const pinLabelPadFar = 12.0;
  static const pinLabelPadV = 4.0;

  /// Names on the map grow with the text setting up to this much, like
  /// other map apps, so they don't cover the routes.
  static const mapTextMaxScale = 1.2;

  // Summary pill
  static const pillTop = 16.0;
  static const pillSide = 16.0;

  /// White strip under the floating tab bar; the sheet sits above it.
  static const tabStripExtra = 8.0;

  // Trips sheet
  /// Sheet height as a share of the screen: start, smallest, largest.
  static const sheetStart = 0.42;
  static const sheetMin = 0.2;
  static const sheetMax = 0.86;
  static const sheetRadius = 32.0;
  static const sheetPaddingH = 22.0;
  static const sheetPaddingTop = 10.0;
  static const sheetGap = 10.0;
  static const rampBarHeight = 10.0;
  static const rampBarRadius = 5.0;
  static const rampLabelGap = 5.0;

  /// Chips are 34 px tall at normal text size.
  static const chipPaddingH = 10.0;
  static const chipPaddingV = 6.0;
  static const chipBorder = 2.0;
  static const chipGap = 6.0;

  /// Trip rows reach this far into the sheet's side padding.
  static const rowInset = 10.0;
  static const rowPaddingH = 12.0;
  static const rowPaddingV = 9.0;
  static const rowRadius = 18.0;
  static const rowGap = 12.0;
  static const swatchWidth = 34.0;
  static const swatchHeight = 8.0;
  static const swatchRadius = 4.0;
}
