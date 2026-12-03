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
  static String homeMeta(String flag, String country, int photos) =>
      '$flag $country · ${_count(photos, 'photo')}';
  static String visitMeta(int days, int photos, {bool domestic = false}) =>
      '${_count(days, 'day')} · ${_count(photos, 'photo')}'
      '${domestic ? ' · $awayFromHome' : ''}';
  static String _count(int n, String noun) =>
      '${_grouped(n)} $noun${n == 1 ? '' : 's'}';

  /// 14210 → "14,210".
  static String _grouped(int n) => n.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );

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
