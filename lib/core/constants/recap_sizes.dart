/// Sizes and timings of the "Wrapped" recap slides, in the app's style.
class RecapSizes {
  RecapSizes._();

  /// How long each slide plays.
  static const slideMs = 5000;

  /// Background color fade between slides.
  static const slideFadeMs = 350;

  // Motion, as fractions (0–1) of a slide's time.
  /// Numbers finish counting up, and bars and rings finish growing, here.
  static const countUpEnd = 0.5;

  /// A count runs fast until [countUpFastEnd] of its time, then ticks the
  /// last [countUpSlowTail] numbers one by one, slowing down.
  static const countUpFastEnd = 0.4;
  static const countUpSlowTail = 5;

  /// The first thing pops in here; each next one [popInStep] later, taking
  /// [popInLength], growing from [popInFrom] of its size.
  static const popInStart = 0.06;
  static const popInStep = 0.04;
  static const popInLength = 0.22;
  static const popInFrom = 0.6;

  /// Slide content starts this far below the top safe area.
  static const contentTop = 44.0;
  static const contentInset = 28.0;

  /// Side margin of chips, cards and buttons.
  static const screenInset = 24.0;

  /// Big numbers sit a little further left than the words under them.
  static const numberInset = 22.0;
  static const bottomInset = 32.0;
  static const gap = 12.0;
  static const gapLg = 20.0;

  // Big numbers ("20", "847") and the smaller ones next to a picture.
  static const number = 200.0;
  static const numberMd = 150.0;
  static const numberTracking = -8.0;

  /// Big numbers' line height: trims the empty space Nunito keeps under
  /// digits, so the word below sits close.
  static const numberLineHeight = 0.82;
  static const wordTop = 4.0;
  static const captionTop = 6.0;

  /// Space kept right of a big number, so it never touches the edge.
  static const numberRightInset = 28.0;

  /// Without a title above it, a big number starts below the ✕ button.
  static const numberTopClear = 28.0;

  /// The number block may take at most this share of a slide's height; the
  /// picture under it gets the rest.
  static const statMaxFraction = 0.46;

  // Close button (top right, under the progress bars).
  static const closeSize = 40.0;
  static const closeTop = 16.0;
  static const closeRight = 14.0;
  static const closeIcon = 22.0;

  // Chips ("✈️ 8 flights").
  static const chipRadius = 20.0;
  static const chipPaddingH = 14.0;
  static const chipPaddingV = 10.0;

  // Tilted photo cards.
  static const photoBorder = 5.0;
  static const photoBorderLg = 6.0;
  static const photoRadius = 26.0;
  static const photoRadiusLg = 30.0;

  // Days slide: two photos at the bottom right.
  static const daysCanvasWidth = 400.0;
  static const daysCanvasHeight = 350.0;
  static const daysBackLeft = 40.0;
  static const daysBackTop = 128.0;
  static const daysBackWidth = 162.0;
  static const daysBackHeight = 196.0;
  static const daysBackAngle = -10.0;
  static const daysFrontLeft = 172.0;
  static const daysFrontTop = 16.0;
  static const daysFrontWidth = 196.0;
  static const daysFrontHeight = 242.0;
  static const daysFrontAngle = 8.0;

  // Busiest day: three photos of that day, fanned out.
  static const dayCanvasWidth = 400.0;
  static const dayCanvasHeight = 300.0;
  static const dayLefts = [10.0, 120.0, 230.0];
  static const dayTops = [60.0, 16.0, 56.0];
  static const dayWidth = 160.0;
  static const dayHeight = 210.0;
  static const dayAngles = [-9.0, 2.0, 10.0];

  // Maps (countries and biggest trip): a framed card.
  static const mapRadius = 28.0;
  static const mapBorder = 6.0;
  static const mapFitPadding = 28.0;
  static const mapMaxZoom = 6.0;
  static const tripMapMaxZoom = 8.0;

  // Countries: a name pill on each country as it lights up.
  static const countryLabelWidth = 150.0;
  static const countryLabelPaddingH = 8.0;
  static const countryLabelPaddingV = 3.0;
  static const countryLabelPopMs = 350;

  /// A tag that would cover another moves up or down by its height plus
  /// this gap, trying this many steps each way.
  static const countryLabelGap = 4.0;
  static const countryLabelTries = 3;

  // Countries: flags under the map.
  static const flag = 30.0;
  static const flagGap = 6.0;
  static const maxFlags = 16;

  // Distance: a night globe with a ring around it.
  static const ringSize = 220.0;
  static const ringStroke = 14.0;

  /// Space between the ring and the globe inside it.
  static const globeInset = 12.0;
  static const globeGlowBlur = 10.0;
  static const globeBorder = 0.5;

  /// The globe turns this many degrees into place while the ring fills.
  static const globeSpin = 50.0;

  /// The globe never tilts further north or south than this.
  static const globeMaxTilt = 35.0;

  /// Faint lights along coastlines: one dot every N border points.
  static const ambientEvery = 8;
  static const ambientLight = 1.3;

  /// A visited city: a soft glow with a bright core.
  static const cityGlow = 9.0;
  static const cityGlowBlur = 5.0;
  static const cityCore = 2.4;

  // Cities: a mosaic of photo tiles, two to a row.
  static const cityColumns = 2;
  static const tileGap = 10.0;
  static const tileRadius = 22.0;
  static const tileInset = 12.0;

  // Photo wall: a grid of trip photos under the number.
  static const wallColumns = 4;
  static const wallGap = 6.0;
  static const wallRadius = 14.0;

  /// The wall starts fading out here (0–1 of its height).
  static const wallFadeFrom = 0.7;

  // Photo personality: an hour-by-hour bar chart.
  static const personalityEmoji = 88.0;
  static const chartMaxHeight = 230.0;
  static const barGap = 3.0;
  static const barRadius = 4.0;

  /// Empty hours still show a sliver of bar.
  static const barMinFraction = 0.03;

  // Favourite spot: full-screen photo.
  static const faveName = 48.0;

  /// Where the photo's dark gradient turns clear, then dark again.
  static const faveScrimClearFrom = 0.22;
  static const faveScrimClearTo = 0.5;

  // Summary: one poster card with every number, photos drifting behind.
  static const summaryWidth = 342.0;
  static const summaryPadding = 16.0;
  static const summaryRadius = 30.0;
  static const summaryTileGap = 10.0;
  static const summaryTileRadius = 18.0;
  static const summaryTilePadding = 12.0;
  static const summaryNumber = 30.0;
  static const summaryBanner = 150.0;
  static const summaryBannerRadius = 20.0;
  static const summaryBannerPadding = 14.0;
  static const summaryWallColumns = 3;
  static const summaryWallGap = 8.0;
  static const summaryWallRadius = 16.0;

  /// The photo wall behind the card leans this much (radians), is drawn
  /// this much bigger than the screen so its edges never show, and drifts
  /// up this far over the slide.
  static const summaryWallTilt = -0.14;
  static const summaryWallScale = 1.4;
  static const summaryWallDrift = 60.0;
}
