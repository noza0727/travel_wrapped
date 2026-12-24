/// Spacing, radii and component sizes from the Claude Design handoff.
class AppSizes {
  AppSizes._();

  // Spacing (4pt grid)
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 28.0;
  static const huge = 32.0;

  /// Side padding of full-width buttons.
  static const screenGutter = 24.0;

  /// Side padding of large hero titles.
  static const titleGutter = 28.0;

  // Radii
  static const radiusSm = 18.0;
  static const radiusMd = 22.0;
  static const radiusLg = 28.0;
  static const radiusXl = 32.0;
  static const radiusFull = 999.0;

  // Buttons
  static const buttonHeight = 62.0;
  static const buttonDepth = 5.0;
  static const buttonDepthPressed = 2.0;
  static const buttonBorder = 2.0;
  static const textButtonHeight = 44.0;

  // Photo cards
  static const photoBorder = 6.0;
  static const photoRadius = 28.0;
  static const badgeOverhang = 10.0;

  // Flag badges (white circle with a flag emoji)
  static const flagBadgeMd = 42.0;
  static const flagBadgeLg = 46.0;
  static const flagBadgeXl = 52.0;
  static const flagEmojiMd = 24.0;
  static const flagEmojiLg = 26.0;
  static const flagEmojiXl = 30.0;

  // Pills
  static const pillPaddingH = 16.0;
  static const pillPaddingV = 10.0;

  // Icons / indicators
  static const iconMd = 24.0;
  static const iconLg = 32.0;
  static const emojiHero = 56.0;
  static const progressStroke = 4.0;

  // Shadows
  static const shadowEdgeY = 4.0;
  static const shadowSmBlur = 12.0;
  static const shadowMdY = 8.0;
  static const shadowMdBlur = 20.0;
  static const shadowLgY = 14.0;
  static const shadowLgBlur = 30.0;
  static const shadowXlY = 18.0;
  static const shadowXlBlur = 36.0;
  static const shadowXxlBlur = 40.0;
  static const shadowChipY = 6.0;
  static const shadowChipBlur = 16.0;
  static const shadowSoftY = 10.0;
  static const shadowSoftBlur = 24.0;
  static const badgeGlowBlur = 18.0;
  static const glowY = 12.0;
  static const glowBlur = 26.0;

  // Motion (milliseconds)
  static const pressDurationMs = 90;
  static const popInDurationMs = 450;

  // Pop-in entrance for chips (start offset and scale).
  static const popInOffset = 14.0;
  static const popInScale = 0.85;

  // Welcome screen — collage drawn on a 390pt-wide design canvas.
  // Photo sizes include the white border; angles are in degrees.
  static const welcomeCanvasWidth = 390.0;
  static const welcomeCanvasHeight = 420.0;
  static const welcomeCanvasTop = 24.0;
  static const welcomeSunSize = 300.0;
  static const welcomeSunTop = -90.0;
  static const welcomeSunRight = -80.0;
  static const welcomeBlobSize = 260.0;
  static const welcomeBlobBottom = 170.0;
  static const welcomeBlobLeft = -120.0;
  static const welcomeBaliLeft = 30.0;
  static const welcomeBaliTop = 44.0;
  static const welcomeBaliWidth = 184.0;
  static const welcomeBaliHeight = 226.0;
  static const welcomeBaliAngle = -8.0;
  static const welcomeThaiLeft = 192.0;
  static const welcomeThaiTop = 20.0;
  static const welcomeThaiWidth = 172.0;
  static const welcomeThaiHeight = 212.0;
  static const welcomeThaiAngle = 7.0;
  static const welcomeMyLeft = 118.0;
  static const welcomeMyTop = 204.0;
  static const welcomeMyWidth = 170.0;
  static const welcomeMyHeight = 198.0;
  static const welcomeMyAngle = -2.0;
  static const welcomePinLeft = 300.0;
  static const welcomePinTop = 258.0;
  static const welcomePinSize = 44.0;
  static const welcomePinAngle = 12.0;

  // Permission screen — same 390pt-wide design canvas as Welcome.
  static const permissionCanvasHeight = 380.0;
  static const permissionPhotoTop = 48.0;
  static const permissionPhotoWidth = 266.0;
  static const permissionPhotoHeight = 316.0;
  static const permissionPhotoAngle = -3.0;
  static const permissionPhotoBorder = 8.0;
  static const permissionPhotoRadius = 34.0;
  static const permissionPlaceLeft = 36.0;
  static const permissionPlaceTop = 96.0;
  static const permissionPlaceAngle = -6.0;
  static const permissionDateRight = 34.0;
  static const permissionDateTop = 300.0;
  static const permissionDateAngle = 5.0;
  static const privacyNotePaddingH = 18.0;

  // Loading screen — same 390pt-wide design canvas as Welcome.
  static const loadingGlowSize = 520.0;
  static const loadingGlowTop = -60.0;
  static const loadingCanvasHeight = 366.0;
  static const loadingStackTop = 78.0;
  static const loadingStackWidth = 220.0;
  static const loadingStackHeight = 270.0;
  static const loadingBackShift = 24.0;
  static const loadingBackLeftAngle = -9.0;
  static const loadingBackRightAngle = 8.0;
  static const loadingPhotoBorder = 7.0;
  static const loadingPhotoRadius = 30.0;
  static const loadingWobbleAngle = 4.0;
  static const loadingWobbleMs = 1900;
  static const loadingStockSwaps = 8;
  static const loadingBadgeSize = 62.0;
  static const loadingBadgeRight = -18.0;
  static const loadingBadgeBottom = -14.0;
  static const loadingChipPaddingH = 20.0;
  static const loadingChipPaddingV = 11.0;

  /// Height split between the photo stack and the chip list (2 : 1), so the
  /// stack keeps its design size on a 390×844 phone and shrinks on smaller.
  static const loadingStackFlex = 2;
  static const loadingChipsFlex = 1;

  // Your countries list (rows follow the design's Map sheet place rows).
  static const choiceThumb = 64.0;
  static const choiceRowPadding = 10.0;
  static const choiceToggle = 34.0;
  static const choiceHiddenOpacity = 0.45;
  static const hintPaddingH = 10.0;
  static const hintPaddingV = 4.0;

  // Confirm-home card on Your countries.
  static const homeCardPadding = 16.0;
  static const homeCardMediaHeight = 120.0;
  static const homeCardPhoto = 120.0;

  /// Zoom of the small map around home (≈ a few hundred km across).
  static const homeMapZoom = 5.0;

  /// Countries this many degrees around home are drawn on the small map.
  static const homeMapSpanDeg = 20.0;
  static const homeDotRadius = 7.0;
  static const homeDotRing = 3.0;
  static const mapBorderWidth = 0.6;

  // Pick home on the map.
  static const pickHomeZoom = 5.0;
  static const pickHomeWorldZoom = 2.0;
  static const pickHomeMinZoom = 1.5;
  static const pickHomeMaxZoom = 12.0;
  static const pickHomePanelPadding = 20.0;

  // Home — country trip cards.
  static const homeTopPadding = 20.0;
  static const homeTitleTop = 4.0;
  static const homeListBottom = 200.0;
  static const tripCardHeight = 410.0;
  static const tripCardGap = 18.0;
  static const tripCardHeaderInset = 18.0;
  static const tripCardFooterInset = 16.0;
  static const tripCardSubtitleTop = 3.0;
  static const tripPillPaddingH = 14.0;
  static const tripPillPaddingV = 9.0;
  static const tripPlayButton = 48.0;
  static const tripPressedScale = 0.98;

  /// Where the photo scrim turns clear, then dark again (0–1 of the height).
  static const tripScrimClearFrom = 0.34;
  static const tripScrimClearTo = 0.62;

  // Recap button floating above the tab bar.
  static const recapButtonBottom = 112.0;

  // Bottom tab bar (Trips / Map / Days).
  static const tabBarHeight = 70.0;
  static const tabBarBottom = 26.0;
  static const tabBarPadding = 7.0;
  static const tabBarGap = 6.0;
  static const tabRadius = 28.0;
  static const tabEmoji = 22.0;
  static const tabInactiveOpacity = 0.65;
  static const tabInactiveSaturation = 0.3;
  static const tabSwitchMs = 200;

  /// Largest text scale inside the fixed-height tab bar.
  static const tabBarMaxTextScale = 1.2;

  // Country story — full-screen photos, one after another.
  static const storyMomentMs = 3200;

  /// Taps on the left part of the screen (0–1 of the width) go back.
  static const storyBackTapFraction = 0.3;

  /// A press longer than this is a hold (pause), not a tap (next / back);
  /// the controls fade out after it, taking [storyControlsFadeMs].
  static const storyHoldMs = 250;
  static const storyControlsFadeMs = 150;
  static const storyProgressTop = 12.0;
  static const storyProgressInset = 12.0;
  static const storyProgressHeight = 4.0;
  static const storyProgressGap = 4.0;
  static const storyHeaderTop = 18.0;
  static const storyHeaderInset = 14.0;
  static const storyHeaderGap = 10.0;

  /// A full-screen photo can be pinched up to this zoom.
  static const photoZoomMax = 4.0;
  static const storyCaptionLeft = 18.0;
  static const storyCaptionBottom = 52.0;

  /// Where the story scrim turns clear, then dark again (0–1 of the height).
  static const storyScrimClearFrom = 0.26;
  static const storyScrimClearTo = 0.7;

  // Edit story — cover, story photos and the photo picker.
  static const editCoverHeight = 220.0;
  static const editGridColumns = 3;
  static const editThumbRadius = 16.0;

  // Place gallery
  static const galleryGap = 6.0;
  static const galleryThumbRadius = 12.0;
  static const editRemoveBadge = 28.0;
  static const editRemoveIcon = 18.0;
  static const editRemoveInset = 6.0;
  static const editSelectedBorder = 3.0;
  static const pickerTakenOpacity = 0.35;

  /// Picker sheet height as a share of the screen.
  static const pickerHeightFraction = 0.85;
  static const sheetHandleWidth = 44.0;
  static const sheetHandleHeight = 5.0;

  // Pull the story down to close it.
  /// Pulled further than this share of the screen height closes it…
  static const storyDismissFraction = 0.2;

  /// …and so does a downward flick faster than this (px/s).
  static const storyDismissVelocity = 800.0;

  /// Size of the story when pulled all the way down.
  static const storyDragMinScale = 0.85;
  static const storySnapBackMs = 200;

  /// Fade between Home and the story when it opens and closes.
  static const storyFadeMs = 220;

  // Photo peek (hold a photo in the picker): pops out over a blur.
  static const previewPopMs = 280;

  /// The card grows from this size with a slight overshoot.
  static const previewStartScale = 0.85;
  static const previewBlurSigma = 20.0;

  /// Most of the screen height the photo card may take.
  static const previewMaxHeightFraction = 0.62;
  static const previewPlaceholderSize = 240.0;
}
