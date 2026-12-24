/// All user-facing copy.
class AppStrings {
  AppStrings._();

  static const appName = 'Travel Wrapped';

  // Welcome
  static const welcomeTitle = 'Turn your trip photos into a travel map ✈️';
  static const welcomeCta = 'Choose photos';

  // Permission
  static const permissionTitle =
      "We'll look at where and when your photos were taken.";
  static const permissionPlace = '📍 Ubud';
  static const permissionDate = '📅 Mar 13';
  static const privacyNote = '🔒 Your photos stay on your phone.';
  static const permissionCta = 'Sounds good 👍';
  static const notNow = 'Not now';
  static const permissionDenied =
      'Photo access is off. Turn it on to build your map.';
  static const openSettings = 'Settings';

  // Loading
  static const loadingTitle = 'Finding your trips…';
  static const loadingDoneTitle = 'All done!';
  static const loadingSearchEmoji = '🔍';
  static const loadingDoneEmoji = '🎉';
  static const seeMyTrips = 'See my trips 🎉';
  static const loadingEmpty =
      "We couldn't find photos with a location yet. "
      'Take some trip photos with location on and come back!';
  static String photoCount(int count) => '📸 $count photos';
  static String countryFound(String flag, String name) => '$flag $name found!';

  // Your countries
  static const yourCountriesTitle = 'Your countries 🌍';
  static const yourCountriesSubtitle =
      "Tap to hide anything you'd rather leave out. You can change it later.";
  static const aroundHome = 'Around home 🏠';
  static const layoverHint = 'Just a layover?';
  static const looksGood = 'Looks good 👍';
  static const saveFailed = "Couldn't save that change. Try again.";
  static const awayFromHome = 'away from home';
  static const homeQuestion = 'Is this your home? 🏠';
  static const homeConfirmedTitle = 'Your home 🏠';
  static const homeNotFoundTitle = "We couldn't find your home";
  static const homeNotFoundBody =
      'Pick it on the map, or skip. Without a home, each trip starts at '
      'its first place.';
  static const homeNoneTitle = 'No home set';
  static const homeNoneBody = 'Each trip starts at its first place.';
  static const homeOptionsBody =
      'Show us where you live, or leave home out completely.';
  static const homeYes = "Yes, that's home";
  static const homeNo = 'Not my home';
  static const homePickOnMap = '📍 Pick on map';
  static const homeNoneOption = "I don't live in these photos";
  static const homeSkip = 'Skip';
  static const homeChange = 'Change';
  static const homePrivacy =
      '🔒 Stays on this phone. Never on your share card.';

  // Pick home on the map
  static const pickHomeTitle = 'Tap where you live';
  static const pickHomeHint =
      'Zoom in and tap your town. It stays on this phone.';
  static const pickHomeOnWater = "That's water. Tap on land.";
  static const pickHomeSave = "That's home";
  static String pickHomeAt(String flag, String country) =>
      'Home in $flag $country';

  static String homeMeta(String flag, String country, int photos) =>
      '$flag $country · ${_count(photos, 'photo')}';
  static String visitMeta(int days, int photos, {bool domestic = false}) =>
      '${_count(days, 'day')} · ${_count(photos, 'photo')}'
      '${domestic ? ' · $awayFromHome' : ''}';
  static String _count(int n, String noun, {String? plural}) =>
      '${_grouped(n)} ${n == 1 ? noun : plural ?? '${noun}s'}';

  /// 14210 → "14,210".
  static String _grouped(int n) => n.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );

  // Home
  static const homeGreeting = 'Hey there 👋';
  static const watchRecap = '✨ Watch my trip recap';
  static const homeEmpty =
      'No trips to show yet. Include a country to see it here.';
  static const chooseCountries = 'Choose countries';
  static String homeTitle(int countries) =>
      "You've been to ${_count(countries, 'country', plural: 'countries')} 🌍";
  static String tripDays(int days) => '☀️ ${_count(days, 'day')}';
  static String tripPhotos(int photos) => '📸 ${_count(photos, 'photo')}';

  /// "Mar 1 – 7, 2026", "Feb 27 – Mar 3, 2026" or
  /// "Dec 28, 2025 – Jan 3, 2026"; a single day is "Mar 1, 2026".
  static String dateRange(DateTime from, DateTime to) {
    final start = '${_months[from.month - 1]} ${from.day}';
    if (from.year != to.year) {
      return '$start, ${from.year} – ${_months[to.month - 1]} ${to.day}, '
          '${to.year}';
    }
    if (from.month != to.month) {
      return '$start – ${_months[to.month - 1]} ${to.day}, ${to.year}';
    }
    if (from.day != to.day) return '$start – ${to.day}, ${to.year}';
    return '$start, ${to.year}';
  }

  // Country story
  static const storyClose = 'Close';
  static String storyPlace(String place) => '📍 $place';

  /// "Wed, Mar 12".
  static String storyDate(DateTime d) =>
      '${_weekdays[d.weekday - 1]}, ${_months[d.month - 1]} ${d.day}';

  // Edit story
  static const editStory = 'Edit story';
  static const back = 'Back';
  static const coverTitle = 'Cover 🖼️';
  static const changeCover = 'Change cover';
  static const storyPhotosTitle = 'Story photos 📸';
  static String storyPhotoCount(int n, int max) => '$n of $max';
  static const editStoryHint = 'Tap a photo to swap it, or ✕ to take it out.';
  static const addPhoto = 'Add photo';
  static const removePhoto = 'Remove photo';
  static const resetStory = 'Reset to automatic';
  static const pickCover = 'Pick a cover';
  static const pickPhoto = 'Pick a photo';
  static const pickerHint = 'Hold a photo to see it bigger.';
  static const usePhoto = 'Use this photo 👍';
  static const currentCover = 'Your cover now';
  static const alreadyInStory = 'Already in your story';

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  // Bottom tabs
  static const tabTrips = 'Trips';
  static const tabMap = 'Map';
  static const tabDays = 'Days';
  static const tabTripsEmoji = '🌍';
  static const tabMapEmoji = '🗺️';
  static const tabDaysEmoji = '📸';

  // Map tab (trip routes)
  static const yourTrips = 'Your trips';
  static const sortTrips = 'Sort trips';
  static const sortNewest = 'Newest';
  static const sortOldest = 'Oldest';
  static const sortLongest = 'Longest';
  static const sortMostPlaces = 'Most places';
  static const mapNoTrips =
      'No trips to draw yet. Trips show up here once you travel away '
      'from home.';

  /// "12 countries · 26 places".
  static String mapSummary(int countries, int places) =>
      '${_count(countries, 'country', plural: 'countries')} · '
      '${_count(places, 'place')}';

  /// "6,200 km".
  static String km(int km) => '${_grouped(km)} km';

  /// "Mar 2025".
  static String monthYear(DateTime d) => '${_months[d.month - 1]} ${d.year}';

  /// "Mar 2025 · 6 places".
  static String tripMeta(DateTime start, int places) =>
      '${monthYear(start)} · ${_count(places, 'place')}';

  /// Accessibility label of a trip's photo pin.
  static String tripPhoto(String place) => 'Photo from $place';

  // Map tab, one trip in focus
  static const allTrips = 'All trips';
  static const yourPlaces = 'Your places 📍';
  static const closeTrip = 'Close trip';
  static const photoUnavailable = "This photo isn't on your phone anymore.";
  static const photoInCloud =
      "You're offline. This photo is in iCloud and will load once you're "
      'back online.';

  /// Accessibility label of a place's photo preview.
  static String seeAllPhotos(String place) => 'See all photos from $place';

  /// "Mar 1–4 · 12 photos", under a place's name in its gallery.
  static String galleryMeta(DateTime from, DateTime to, int photos) =>
      '${shortDateRange(from, to)} · ${_count(photos, 'photo')}';

  /// Accessibility label of one of a place's photos.
  static String placePhoto(String place, int n) => 'Photo $n from $place';

  // Map pin photo, chosen in a place's gallery
  static const usePinPhoto = 'Use as pin photo';
  static const useAutomaticPin = 'Pick automatically';
  static const pinPhotoMenuTitle = 'Map pin photo';
  static const pinPhotoHint = 'Long-press a photo to show it on the map.';
  static const pinPhotoSet = 'Pin photo updated';
  static const pinPhotoAutomatic = 'Pin photo picked automatically';
  static const onTheMap = 'On the map';
  static const pinPhotoBadge = 'shown on the map';
  static const pinPhotoSaveFailed = "Couldn't save the pin photo.";

  /// Accessibility label of the round photo beside a place's name.
  static String pinPhotoOf(String place) => 'Map pin photo for $place';
  static const kmUnit = 'km';

  /// "Thailand · Mar 2025".
  static String tripPill(String title, DateTime start) =>
      '$title · ${monthYear(start)}';

  /// "Mar 1 – 20, 2025 · 20 days".
  static String tripDates(DateTime from, DateTime to, int days) =>
      '${dateRange(from, to)} · ${_count(days, 'day')}';

  /// "Mar 1", "Mar 1–4" or "Feb 27 – Mar 3".
  static String shortDateRange(DateTime from, DateTime to) {
    final start = '${_months[from.month - 1]} ${from.day}';
    if (from.month != to.month || from.year != to.year) {
      return '$start – ${_months[to.month - 1]} ${to.day}';
    }
    return from.day == to.day ? start : '$start–${to.day}';
  }

  /// Tile labels under a number: "countries", "place".
  static String countriesLabel(int n) => n == 1 ? 'country' : 'countries';
  static String placesLabel(int n) => n == 1 ? 'place' : 'places';

  /// "1,234": a number on a stat tile.
  static String grouped(int n) => _grouped(n);

  // Common states
  static const errorTitle = 'Oops, something went wrong';
  static const retry = 'Try again';
  static const errorEmoji = '🤔';
  static const emptyEmoji = '🧳';

  // Flags
  static const flagIndonesia = '🇮🇩';
  static const flagThailand = '🇹🇭';
  static const flagMalaysia = '🇲🇾';
  static const pinEmoji = '📍';
}
