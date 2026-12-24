import 'package:flutter/painting.dart';

/// Every color used in the app, taken from the Claude Design handoff.
class AppColors {
  AppColors._();

  // Brand — the warm yellow "press me" color.
  static const primary = Color(0xFFFFCF3D);
  static const primaryEdge = Color(0xFFE5AE14);
  static const onPrimary = Color(0xFF23201C);

  // Surfaces
  static const background = Color(0xFFFFF8EE);
  static const surface = Color(0xFFFFFFFF);
  static const highlight = Color(0xFFFFF6DE);
  static const photoPlaceholder = Color(0xFFDDDDDD);

  /// Near-opaque white for pills that sit on photos.
  static const surfaceOnPhoto = Color(0xF0FFFFFF);

  /// Background of the selected tab in the bottom tab bar.
  static const tabSelected = Color(0xFFFFF1C2);

  // Photo scrims (dark gradient that keeps white text readable).
  static const scrimTop = Color(0x73000000);
  static const scrimBottom = Color(0x66000000);
  static const scrimClear = Color(0x00000000);

  // Country story (full-screen photos on black).
  static const storyBackground = Color(0xFF000000);
  static const storyScrim = Color(0x80000000);
  static const storyTrack = Color(0x66FFFFFF);
  static const storyCloseBackground = Color(0x40000000);

  // Recap ("Wrapped") slides.
  static const recapViolet = Color(0xFF7A6CE8);

  /// The unfilled part of the ring around the Earth.
  static const recapRingTrack = Color(0x33FFFFFF);

  /// The night globe on the distance slide: dark sea, darker land,
  /// a blue halo, warm city lights.
  static const recapGlobeSea = Color(0xFF0C1428);
  static const recapGlobeSeaEdge = Color(0xFF03050C);
  static const recapGlobeLand = Color(0xFF1A2236);
  static const recapGlobeVisited = Color(0xFF3A3424);
  static const recapGlobeBorder = Color(0x26FFFFFF);
  static const recapGlobeHalo = Color(0x8059A8FF);
  static const recapGlobeShine = Color(0x1FFFFFFF);
  static const recapAmbientLight = Color(0x66FFD27A);
  static const recapCityGlow = Color(0xCCFFC23D);
  static const recapCityCore = Color(0xFFFFF4D6);

  /// The last slide: a night background, trip photos dimmed behind the
  /// card, and labels on its coloured tiles.
  static const recapNight = Color(0xFF0E1322);
  static const recapNightScrim = Color(0xB30E1322);
  static const recapNightScrimDeep = Color(0xF20E1322);
  static const recapTileLabelOnDark = Color(0xD9FFFFFF);

  /// Progress track on the blue first slide, and on the lighter ones.
  static const recapTrackOnBlue = Color(0x59FFFFFF);
  static const recapTrack = Color(0x2623201C);
  static const recapClose = Color(0x4DFFFFFF);

  /// Soft red-brown under the white "photos" word.
  static const recapWordShadow = Color(0x40781E14);

  /// Darkens the blurred screen behind a photo peek.
  static const previewDim = Color(0x59000000);

  // Dark mode surfaces (the design's device frame tone).
  static const backgroundDark = Color(0xFF1D1B19);
  static const surfaceDark = Color(0xFF2A2724);

  // Text
  static const textPrimary = Color(0xFF23201C);
  static const textSecondary = Color(0xFF8F857B);
  static const textTertiary = Color(0xFF6F665D);
  static const textOnPhoto = Color(0xFFFFFFFF);

  // Accents
  static const sun = Color(0xFFFFE27A);
  static const sunSoft = Color(0xFFFFF0C2);
  static const blue = Color(0xFF2F86F6);
  static const blueDeep = Color(0xFF1B5DB5);
  static const blueTint = Color(0xFFE3F0FF);
  static const blueSoft = Color(0xFFDCEBFF);
  static const coral = Color(0xFFFF6F5E);
  static const coralTint = Color(0xFFFFE1DC);
  static const mapWater = Color(0xFFB5D0EC);

  // Map land (the design's Map tab)
  static const mapLand = Color(0xFFFFFDF8);
  static const mapBorder = Color(0xFFE6DDCF);
  static const mapVisited = Color(0xFFFFF0C2);
  static const mapVisitedBorder = Color(0xFFEBC97A);

  // Map details: quiet atlas colors under the trips
  static const mapRiver = Color(0xFFA6C8EA);
  static const mapLabelCountry = Color(0xFFA89C8E);
  static const mapLabelVisited = Color(0xFF7A6230);
  static const mapLabelCity = Color(0xFF6F665D);
  static const mapCityDot = Color(0xFF8F857B);
  static const mapLabelWater = Color(0xFF5B8CC2);

  /// Dot that marks home on the user's own confirm screens only.
  static const homeDot = coral;

  /// Trip colors by time, oldest → newest (the Map tab's time ramp).
  static const journeyRamp = [
    Color(0xFFF2B300),
    Color(0xFFFF9A2E),
    Color(0xFFFF6F5E),
    Color(0xFFE8578A),
    Color(0xFFB45FC4),
    Color(0xFF7A6CE8),
    Color(0xFF2F86F6),
    Color(0xFF1B5DB5),
  ];

  /// Pale tint of each [journeyRamp] color; a trip's first leg starts
  /// near it.
  static const journeyRampTint = [
    Color(0xFFFFE7A0),
    Color(0xFFFFD3A6),
    Color(0xFFFFC7BE),
    Color(0xFFF7BDD2),
    Color(0xFFE3C4EC),
    Color(0xFFCEC8F7),
    Color(0xFFB9D7FC),
    Color(0xFFA9C3E9),
  ];

  /// White road edges, rings and chevrons on trip routes.
  static const routeWhite = surface;

  /// Soft shadow under flight ribbons (brown at 28%).
  static const routeShadow = Color(0x473C280A);

  /// Shadow under stop bubbles (brown at 30%).
  static const stopShadow = Color(0x4D3C280A);

  /// Shadow under photo pins (black at 30%).
  static const pinShadow = Color(0x4D000000);

  // Borders
  static const border = Color(0xFFEAE2D5);
  static const borderLight = Color(0xFFEFE8DC);
  static const handle = Color(0xFFE4DDD2);

  // Shadows (warm brown and black at fixed opacities)
  static const shadowWarm12 = Color(0x1F503210);
  static const shadowWarm16 = Color(0x29503210);
  static const shadowWarm18 = Color(0x2E503210);
  static const shadowWarm20 = Color(0x33503210);
  static const shadowWarm24 = Color(0x3D503210);
  static const shadowBrown18 = Color(0x2E3C280A);
  static const shadowBlack15 = Color(0x26000000);
  static const shadowBlack25 = Color(0x40000000);
  static const shadowPrimaryGlow = Color(0x66FFBE28);
  static const shadowBlueGlow = Color(0x662F86F6);
}
