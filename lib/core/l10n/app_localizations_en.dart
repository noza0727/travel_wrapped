// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeTitle => 'Turn your trip photos into a travel map ✈️';

  @override
  String get welcomeCta => 'Choose photos';

  @override
  String get permissionTitle =>
      'We\'ll look at where and when your photos were taken.';

  @override
  String get permissionPlace => '📍 Ubud';

  @override
  String get permissionDate => '📅 Mar 13';

  @override
  String get privacyNote => '🔒 Your photos stay on your phone.';

  @override
  String get permissionCta => 'Sounds good 👍';

  @override
  String get notNow => 'Not now';

  @override
  String get permissionDenied =>
      'Photo access is off. Turn it on to build your map.';

  @override
  String get openSettings => 'Settings';

  @override
  String get loadingTitle => 'Finding your trips…';

  @override
  String get loadingDoneTitle => 'All done!';

  @override
  String get seeMyTrips => 'See my trips 🎉';

  @override
  String get loadingEmpty =>
      'We couldn\'t find photos with a location yet. Take some trip photos with location on and come back!';

  @override
  String countryFound(String flag, String country) {
    return '$flag $country found!';
  }

  @override
  String get yourCountriesTitle => 'Your countries 🌍';

  @override
  String get yourCountriesSubtitle =>
      'Tap to hide anything you\'d rather leave out. You can change it later.';

  @override
  String get aroundHome => 'Around home 🏠';

  @override
  String get layoverHint => 'Just a layover?';

  @override
  String get looksGood => 'Looks good 👍';

  @override
  String get saveFailed => 'Couldn\'t save that change. Try again.';

  @override
  String get awayFromHome => 'away from home';

  @override
  String get homeQuestion => 'Is this your home? 🏠';

  @override
  String get homeConfirmedTitle => 'Your home 🏠';

  @override
  String get homeNotFoundTitle => 'We couldn\'t find your home';

  @override
  String get homeNotFoundBody =>
      'Pick it on the map, or skip. Without a home, each trip starts at its first place.';

  @override
  String get homeNoneTitle => 'No home set';

  @override
  String get homeNoneBody => 'Each trip starts at its first place.';

  @override
  String get homeOptionsBody =>
      'Show us where you live, or leave home out completely.';

  @override
  String get homeYes => 'Yes, that\'s home';

  @override
  String get homeNo => 'Not my home';

  @override
  String get homePickOnMap => '📍 Pick on map';

  @override
  String get homeNoneOption => 'I don\'t live in these photos';

  @override
  String get homeSkip => 'Skip';

  @override
  String get homeChange => 'Change';

  @override
  String get homePrivacy => '🔒 Stays on this phone. Never on your share card.';

  @override
  String get pickHomeTitle => 'Tap where you live';

  @override
  String get pickHomeHint =>
      'Zoom in and tap your town. It stays on this phone.';

  @override
  String get pickHomeOnWater => 'That\'s water. Tap on land.';

  @override
  String get pickHomeSave => 'That\'s home';

  @override
  String pickHomeAt(String flag, String country) {
    return 'Home in $flag $country';
  }

  @override
  String get homeGreeting => 'Hey there 👋';

  @override
  String get watchRecap => '✨ Watch my trip recap';

  @override
  String get homeEmpty =>
      'No trips to show yet. Include a country to see it here.';

  @override
  String get chooseCountries => 'Choose countries';

  @override
  String homeTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString countries',
      one: '1 country',
    );
    return 'You\'ve been to $_temp0 🌍';
  }

  @override
  String get close => 'Close';

  @override
  String get editStory => 'Edit story';

  @override
  String get back => 'Back';

  @override
  String get coverTitle => 'Cover 🖼️';

  @override
  String get changeCover => 'Change cover';

  @override
  String get storyPhotosTitle => 'Story photos 📸';

  @override
  String storyPhotoCount(int count, int max) {
    return '$count of $max';
  }

  @override
  String get editStoryHint => 'Tap a photo to swap it, or ✕ to take it out.';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get resetStory => 'Reset to automatic';

  @override
  String get pickCover => 'Pick a cover';

  @override
  String get pickPhoto => 'Pick a photo';

  @override
  String get pickerHint => 'Hold a photo to see it bigger.';

  @override
  String get usePhoto => 'Use this photo 👍';

  @override
  String get currentCover => 'Your cover now';

  @override
  String get alreadyInStory => 'Already in your story';

  @override
  String get tabTrips => 'Trips';

  @override
  String get tabMap => 'Map';

  @override
  String get tabDays => 'Days';

  @override
  String get yourTrips => 'Your trips';

  @override
  String get sortTrips => 'Sort trips';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortLongest => 'Longest';

  @override
  String get sortMostPlaces => 'Most places';

  @override
  String get mapNoTrips =>
      'No trips to draw yet. Trips show up here once you travel away from home.';

  @override
  String get allTrips => 'All trips';

  @override
  String get yourPlaces => 'Your places 📍';

  @override
  String get closeTrip => 'Close trip';

  @override
  String tripPhoto(String place) {
    return 'Photo from $place';
  }

  @override
  String get photoUnavailable => 'This photo isn\'t on your phone anymore.';

  @override
  String seeAllPhotos(String place) {
    return 'See all photos from $place';
  }

  @override
  String placePhoto(int number, String place) {
    return 'Photo $number from $place';
  }

  @override
  String get usePinPhoto => 'Use as pin photo';

  @override
  String get useAutomaticPin => 'Pick automatically';

  @override
  String get pinPhotoMenuTitle => 'Map pin photo';

  @override
  String get pinPhotoHint => 'Long-press a photo to show it on the map.';

  @override
  String get pinPhotoSet => 'Pin photo updated';

  @override
  String get pinPhotoAutomatic => 'Pin photo picked automatically';

  @override
  String get onTheMap => 'On the map';

  @override
  String get pinPhotoBadge => 'shown on the map';

  @override
  String get pinPhotoSaveFailed => 'Couldn\'t save the pin photo.';

  @override
  String pinPhotoOf(String place) {
    return 'Map pin photo for $place';
  }

  @override
  String get errorTitle => 'Oops, something went wrong';

  @override
  String get retry => 'Try again';

  @override
  String get errorPhotoLibrary => 'We couldn\'t read your photo library.';

  @override
  String get errorMapData => 'We couldn\'t load the map data.';

  @override
  String get errorTrips => 'We couldn\'t load your trips.';

  @override
  String get errorNoCountryPhotos => 'No photos for this country.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String photos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String places(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String countries(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString countries',
      one: '1 country',
    );
    return '$_temp0';
  }

  @override
  String placesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'places',
      one: 'place',
    );
    return '$_temp0';
  }

  @override
  String countriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'countries',
      one: 'country',
    );
    return '$_temp0';
  }

  @override
  String km(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString km';
  }

  @override
  String get kmLabel => 'km';

  @override
  String tripTitleTwo(String a, String b) {
    return '$a & $b';
  }

  @override
  String tripTitleThree(String a, String b, String c) {
    return '$a, $b & $c';
  }

  @override
  String tripTitleMore(String a, String b) {
    return '$a, $b and more';
  }

  @override
  String dayOfMonth(String month, int day) {
    return '$month $day';
  }

  @override
  String weekdayDate(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String monthYear(String month, int year) {
    return '$month $year';
  }

  @override
  String dateWithYear(String date, int year) {
    return '$date, $year';
  }

  @override
  String daysInMonth(String month, int from, int to) {
    return '$month $from – $to';
  }

  @override
  String daysInMonthShort(String month, int from, int to) {
    return '$month $from–$to';
  }

  @override
  String dateSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String countryName(String code, String name) {
    String _temp0 = intl.Intl.selectLogic(code, {'other': '$name'});
    return '$_temp0';
  }
}
