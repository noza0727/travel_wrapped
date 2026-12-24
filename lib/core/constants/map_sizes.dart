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
  static const roadCurve = 0.16;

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

  /// Legs and stops this far outside the screen are still drawn, so wide
  /// ribbons and stops don't pop at the edges.
  static const offscreenMargin = 64.0;

  /// The direction chevron sits this far along a flight.
  static const chevronAt = 0.62;
  static const chevronSize = 4.0;
  static const chevronStroke = 2.4;

  /// Road leg arrows end this far short of the photo or dot of the
  /// place the leg goes to.
  static const arrowGap = 3.0;

  /// Steps used to find where a leg leaves a photo pin, then halvings to
  /// pin it down (to well under a pixel).
  static const curveCutSteps = 48;
  static const curveCutRefine = 12;

  /// Flights are drawn this much of the way from their leg colors to the
  /// trip's full color, so their wide ribbons never look washed out.
  static const flightColorStrength = 0.7;

  /// Road legs are curved arrows growing from [roadWidthStart] to
  /// [roadWidthEnd], with a filled head [roadHeadLength] long and
  /// [roadHeadWidth] wide whose barbs reach back by [roadHeadNotch].
  static const roadWidthStart = 1.2;
  static const roadWidthEnd = 5.0;
  static const roadHeadLength = 12.0;
  static const roadHeadWidth = 13.0;
  static const roadHeadNotch = 3.5;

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
  /// The 🏠 badge at home: size, coral ring, emoji.
  static const homeMarker = 28.0;
  static const homeMarkerBorder = 2.5;
  static const homeMarkerEmoji = 14.0;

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

  /// A name moved up or down is centered this share of the photo's radius
  /// off level: on the photo's top or bottom edge.
  static const pinLabelLift = 1.0;

  /// Each less preferred spot for a name counts as this much covered leg
  /// (px), so a name moves only to get clear of a leg, not for a pixel.
  static const pinLabelSpotCost = 4.0;

  /// A leg closer than this to a name counts as covered by it.
  static const pinLabelLegClearance = 5.0;

  /// The name pill tucks this far under the photo.
  static const pinLabelTuck = 4.0;
  static const pinLabelPadNear = 10.0;
  static const pinLabelPadFar = 12.0;
  static const pinLabelPadV = 4.0;

  /// Names on the map grow with the text setting up to this much, like
  /// other map apps, so they don't cover the routes.
  static const mapTextMaxScale = 1.2;

  // Map details (names, rivers, lakes)
  /// Names show this much earlier than Natural Earth suggests: there is
  /// room, and names that would collide are left out anyway.
  static const labelZoomBoost = 1.0;

  /// Names closer than this to one another are left out.
  static const labelGap = 6.0;

  /// Names longer than this wrap to a second line.
  static const labelMaxWidth = 120.0;
  static const labelHalo = 3.0;
  static const oceanLabelSize = 13.0;
  static const oceanLabelSpacing = 3.0;
  static const waterLabelSize = 11.0;
  static const countryLabelSize = 11.0;
  static const countryLabelSpacing = 1.2;
  static const capitalLabelSize = 12.0;
  static const cityLabelSize = 11.0;

  /// City dots; a capital's dot has a white center.
  static const cityDot = 2.5;
  static const capitalDot = 3.5;
  static const capitalDotCenter = 1.5;

  /// Gap between a city dot and its name.
  static const cityLabelGap = 4.0;
  static const riverWidth = 1.2;

  // One trip in focus
  /// Photo pins at each stop of the trip in focus.
  static const focusPin = 38.0;

  /// Stops closer than one photo on screen share a pin until zoomed in.
  static const pinMergeDistance = focusPin;

  /// A pin this close to the previous one puts its name on the other side.
  static const pinAlternateDistance = 90.0;

  /// Extra fit padding around one trip, so its bigger pins clear the
  /// sheet and the screen sides.
  static const focusFitExtra = focusPin / 2;

  /// Top fit padding for one trip: its pill is a single line, so pins
  /// can come up to just under it.
  static const focusFitTop = pillTop + backButton + backGap + focusPin / 2;

  /// A picked place is zoomed until other places are this far from it,
  /// so its pin and name stand apart.
  static const placeApart = focusPin * 2;

  /// Taps this close to a stop dot count as tapping it.
  static const tapSlop = 24.0;

  /// The camera fit for one trip zooms in at most this far.
  static const focusFitMaxZoom = 8.0;

  /// Camera flight to and from a trip.
  static const flyDuration = Duration(milliseconds: 700);

  /// Other trips while one is in focus keep their look at this opacity,
  /// and their photo pins at [fadedPinOpacity], so they stay tappable.
  static const fadedOpacity = 0.4;
  static const fadedPinOpacity = 0.75;

  /// Round back button next to the pill.
  static const backButton = 44.0;
  static const backGap = 8.0;

  // Your places sheet
  static const tileGap = 10.0;
  static const tilePaddingH = 14.0;
  static const tilePaddingV = 12.0;
  static const tileRadius = 20.0;
  static const placeThumb = 44.0;
  static const placeThumbRadius = 12.0;
  static const placeRowPaddingV = 6.0;

  /// A picked place shows its first [previewPhotos] photos, [stripGap]
  /// apart, then an arrow to its gallery.
  static const previewPhotos = 4;
  static const stripGap = 6.0;

  /// A picked row scrolls to this share of the visible list (0 = top).
  static const pickedRowAlignment = 0.3;

  // Summary pill
  static const pillTop = 16.0;
  static const pillSide = 16.0;

  /// White strip under the floating tab bar; the sheet sits above it.
  static const tabStripExtra = 8.0;

  // Trips sheet
  /// Sheet height as a share of the screen: start, smallest, largest.
  /// The largest leaves the map in view while the list scrolls.
  static const sheetStart = 0.36;
  static const sheetMin = 0.2;
  static const sheetMax = 0.52;

  /// How long the sheet takes to shrink when the map is tapped.
  static const sheetCollapse = Duration(milliseconds: 260);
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
