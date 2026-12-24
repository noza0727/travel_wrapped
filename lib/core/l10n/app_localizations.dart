// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// Welcome screen headline.
  ///
  /// In en, this message translates to:
  /// **'Turn your trip photos into a travel map ✈️'**
  String get welcomeTitle;

  /// No description provided for @welcomeCta.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get welcomeCta;

  /// No description provided for @permissionTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll look at where and when your photos were taken.'**
  String get permissionTitle;

  /// Example place on the Permission collage.
  ///
  /// In en, this message translates to:
  /// **'📍 Ubud'**
  String get permissionPlace;

  /// Example date on the Permission collage.
  ///
  /// In en, this message translates to:
  /// **'📅 Mar 13'**
  String get permissionDate;

  /// No description provided for @privacyNote.
  ///
  /// In en, this message translates to:
  /// **'🔒 Your photos stay on your phone.'**
  String get privacyNote;

  /// No description provided for @permissionCta.
  ///
  /// In en, this message translates to:
  /// **'Sounds good 👍'**
  String get permissionCta;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo access is off. Turn it on to build your map.'**
  String get permissionDenied;

  /// Button that opens the phone settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// No description provided for @loadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Finding your trips…'**
  String get loadingTitle;

  /// No description provided for @loadingDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All done!'**
  String get loadingDoneTitle;

  /// No description provided for @seeMyTrips.
  ///
  /// In en, this message translates to:
  /// **'See my trips 🎉'**
  String get seeMyTrips;

  /// No description provided for @loadingEmpty.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find photos with a location yet. Take some trip photos with location on and come back!'**
  String get loadingEmpty;

  /// A country found while scanning photos.
  ///
  /// In en, this message translates to:
  /// **'{flag} {country} found!'**
  String countryFound(String flag, String country);

  /// No description provided for @yourCountriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your countries 🌍'**
  String get yourCountriesTitle;

  /// No description provided for @yourCountriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to hide anything you\'d rather leave out. You can change it later.'**
  String get yourCountriesSubtitle;

  /// No description provided for @aroundHome.
  ///
  /// In en, this message translates to:
  /// **'Around home 🏠'**
  String get aroundHome;

  /// No description provided for @layoverHint.
  ///
  /// In en, this message translates to:
  /// **'Just a layover?'**
  String get layoverHint;

  /// No description provided for @looksGood.
  ///
  /// In en, this message translates to:
  /// **'Looks good 👍'**
  String get looksGood;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that change. Try again.'**
  String get saveFailed;

  /// Added after days and photos of trips within the home country.
  ///
  /// In en, this message translates to:
  /// **'away from home'**
  String get awayFromHome;

  /// No description provided for @homeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Is this your home? 🏠'**
  String get homeQuestion;

  /// No description provided for @homeConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your home 🏠'**
  String get homeConfirmedTitle;

  /// No description provided for @homeNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find your home'**
  String get homeNotFoundTitle;

  /// No description provided for @homeNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Pick it on the map, or skip. Without a home, each trip starts at its first place.'**
  String get homeNotFoundBody;

  /// No description provided for @homeNoneTitle.
  ///
  /// In en, this message translates to:
  /// **'No home set'**
  String get homeNoneTitle;

  /// No description provided for @homeNoneBody.
  ///
  /// In en, this message translates to:
  /// **'Each trip starts at its first place.'**
  String get homeNoneBody;

  /// No description provided for @homeOptionsBody.
  ///
  /// In en, this message translates to:
  /// **'Show us where you live, or leave home out completely.'**
  String get homeOptionsBody;

  /// No description provided for @homeYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, that\'s home'**
  String get homeYes;

  /// No description provided for @homeNo.
  ///
  /// In en, this message translates to:
  /// **'Not my home'**
  String get homeNo;

  /// No description provided for @homePickOnMap.
  ///
  /// In en, this message translates to:
  /// **'📍 Pick on map'**
  String get homePickOnMap;

  /// No description provided for @homeNoneOption.
  ///
  /// In en, this message translates to:
  /// **'I don\'t live in these photos'**
  String get homeNoneOption;

  /// No description provided for @homeSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get homeSkip;

  /// No description provided for @homeChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get homeChange;

  /// The share card is a 9:16 picture for Stories.
  ///
  /// In en, this message translates to:
  /// **'🔒 Stays on this phone. Never on your share card.'**
  String get homePrivacy;

  /// No description provided for @pickHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap where you live'**
  String get pickHomeTitle;

  /// No description provided for @pickHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Zoom in and tap your town. It stays on this phone.'**
  String get pickHomeHint;

  /// No description provided for @pickHomeOnWater.
  ///
  /// In en, this message translates to:
  /// **'That\'s water. Tap on land.'**
  String get pickHomeOnWater;

  /// No description provided for @pickHomeSave.
  ///
  /// In en, this message translates to:
  /// **'That\'s home'**
  String get pickHomeSave;

  /// No description provided for @pickHomeAt.
  ///
  /// In en, this message translates to:
  /// **'Home in {flag} {country}'**
  String pickHomeAt(String flag, String country);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hey there 👋'**
  String get homeGreeting;

  /// No description provided for @watchRecap.
  ///
  /// In en, this message translates to:
  /// **'✨ Watch my trip recap'**
  String get watchRecap;

  /// No description provided for @homeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No trips to show yet. Include a country to see it here.'**
  String get homeEmpty;

  /// No description provided for @chooseCountries.
  ///
  /// In en, this message translates to:
  /// **'Choose countries'**
  String get chooseCountries;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been to {count, plural, =1{1 country} other{{count} countries}} 🌍'**
  String homeTitle(int count);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Title and button: change the cover and photos of a country story.
  ///
  /// In en, this message translates to:
  /// **'Edit story'**
  String get editStory;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @coverTitle.
  ///
  /// In en, this message translates to:
  /// **'Cover 🖼️'**
  String get coverTitle;

  /// No description provided for @changeCover.
  ///
  /// In en, this message translates to:
  /// **'Change cover'**
  String get changeCover;

  /// No description provided for @storyPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Story photos 📸'**
  String get storyPhotosTitle;

  /// No description provided for @storyPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max}'**
  String storyPhotoCount(int count, int max);

  /// No description provided for @editStoryHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo to swap it, or ✕ to take it out.'**
  String get editStoryHint;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @resetStory.
  ///
  /// In en, this message translates to:
  /// **'Reset to automatic'**
  String get resetStory;

  /// No description provided for @pickCover.
  ///
  /// In en, this message translates to:
  /// **'Pick a cover'**
  String get pickCover;

  /// No description provided for @pickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Pick a photo'**
  String get pickPhoto;

  /// No description provided for @pickerHint.
  ///
  /// In en, this message translates to:
  /// **'Hold a photo to see it bigger.'**
  String get pickerHint;

  /// No description provided for @usePhoto.
  ///
  /// In en, this message translates to:
  /// **'Use this photo 👍'**
  String get usePhoto;

  /// No description provided for @currentCover.
  ///
  /// In en, this message translates to:
  /// **'Your cover now'**
  String get currentCover;

  /// No description provided for @alreadyInStory.
  ///
  /// In en, this message translates to:
  /// **'Already in your story'**
  String get alreadyInStory;

  /// Bottom tab; keep it short.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get tabTrips;

  /// Bottom tab; keep it short.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// Bottom tab; keep it short.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get tabDays;

  /// No description provided for @yourTrips.
  ///
  /// In en, this message translates to:
  /// **'Your trips'**
  String get yourTrips;

  /// Accessibility label of the sort chips.
  ///
  /// In en, this message translates to:
  /// **'Sort trips'**
  String get sortTrips;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortOldest;

  /// Sorts trips by distance.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get sortLongest;

  /// No description provided for @sortMostPlaces.
  ///
  /// In en, this message translates to:
  /// **'Most places'**
  String get sortMostPlaces;

  /// No description provided for @mapNoTrips.
  ///
  /// In en, this message translates to:
  /// **'No trips to draw yet. Trips show up here once you travel away from home.'**
  String get mapNoTrips;

  /// No description provided for @allTrips.
  ///
  /// In en, this message translates to:
  /// **'All trips'**
  String get allTrips;

  /// No description provided for @yourPlaces.
  ///
  /// In en, this message translates to:
  /// **'Your places 📍'**
  String get yourPlaces;

  /// No description provided for @closeTrip.
  ///
  /// In en, this message translates to:
  /// **'Close trip'**
  String get closeTrip;

  /// Accessibility label of a trip's photo pin.
  ///
  /// In en, this message translates to:
  /// **'Photo from {place}'**
  String tripPhoto(String place);

  /// No description provided for @photoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This photo isn\'t on your phone anymore.'**
  String get photoUnavailable;

  /// Accessibility label of a place's photo preview.
  ///
  /// In en, this message translates to:
  /// **'See all photos from {place}'**
  String seeAllPhotos(String place);

  /// Accessibility label of one of a place's photos.
  ///
  /// In en, this message translates to:
  /// **'Photo {number} from {place}'**
  String placePhoto(int number, String place);

  /// Shows this photo on the map pin of its place.
  ///
  /// In en, this message translates to:
  /// **'Use as pin photo'**
  String get usePinPhoto;

  /// No description provided for @useAutomaticPin.
  ///
  /// In en, this message translates to:
  /// **'Pick automatically'**
  String get useAutomaticPin;

  /// No description provided for @pinPhotoMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Map pin photo'**
  String get pinPhotoMenuTitle;

  /// No description provided for @pinPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press a photo to show it on the map.'**
  String get pinPhotoHint;

  /// No description provided for @pinPhotoSet.
  ///
  /// In en, this message translates to:
  /// **'Pin photo updated'**
  String get pinPhotoSet;

  /// No description provided for @pinPhotoAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Pin photo picked automatically'**
  String get pinPhotoAutomatic;

  /// No description provided for @onTheMap.
  ///
  /// In en, this message translates to:
  /// **'On the map'**
  String get onTheMap;

  /// Accessibility: added after a photo label.
  ///
  /// In en, this message translates to:
  /// **'shown on the map'**
  String get pinPhotoBadge;

  /// No description provided for @pinPhotoSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the pin photo.'**
  String get pinPhotoSaveFailed;

  /// Accessibility label of the round photo beside a place's name.
  ///
  /// In en, this message translates to:
  /// **'Map pin photo for {place}'**
  String pinPhotoOf(String place);

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Oops, something went wrong'**
  String get errorTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @errorPhotoLibrary.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read your photo library.'**
  String get errorPhotoLibrary;

  /// No description provided for @errorMapData.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the map data.'**
  String get errorMapData;

  /// No description provided for @errorTrips.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your trips.'**
  String get errorTrips;

  /// No description provided for @errorNoCountryPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos for this country.'**
  String get errorNoCountryPhotos;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String days(int count);

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String photos(int count);

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String places(int count);

  /// No description provided for @countries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country} other{{count} countries}}'**
  String countries(int count);

  /// Label under a number, which is shown separately.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{place} other{places}}'**
  String placesLabel(int count);

  /// Label under a number, which is shown separately.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{country} other{countries}}'**
  String countriesLabel(int count);

  /// No description provided for @km.
  ///
  /// In en, this message translates to:
  /// **'{count} km'**
  String km(int count);

  /// Label under a number, which is shown separately.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get kmLabel;

  /// A trip named after its countries.
  ///
  /// In en, this message translates to:
  /// **'{a} & {b}'**
  String tripTitleTwo(String a, String b);

  /// No description provided for @tripTitleThree.
  ///
  /// In en, this message translates to:
  /// **'{a}, {b} & {c}'**
  String tripTitleThree(String a, String b, String c);

  /// No description provided for @tripTitleMore.
  ///
  /// In en, this message translates to:
  /// **'{a}, {b} and more'**
  String tripTitleMore(String a, String b);

  /// "Mar 1". Month is a short name from the calendar.
  ///
  /// In en, this message translates to:
  /// **'{month} {day}'**
  String dayOfMonth(String month, int day);

  /// "Wed, Mar 12". Date is dayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'{weekday}, {date}'**
  String weekdayDate(String weekday, String date);

  /// "Mar 2025".
  ///
  /// In en, this message translates to:
  /// **'{month} {year}'**
  String monthYear(String month, int year);

  /// "Mar 1, 2026". Date is dayOfMonth, daysInMonth or dateSpan.
  ///
  /// In en, this message translates to:
  /// **'{date}, {year}'**
  String dateWithYear(String date, int year);

  /// "Mar 1 – 7".
  ///
  /// In en, this message translates to:
  /// **'{month} {from} – {to}'**
  String daysInMonth(String month, int from, int to);

  /// "Mar 1–4", for tight spots.
  ///
  /// In en, this message translates to:
  /// **'{month} {from}–{to}'**
  String daysInMonthShort(String month, int from, int to);

  /// "Feb 27 – Mar 3". Both are dayOfMonth or dateWithYear.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String dateSpan(String from, String to);

  /// A country by its two-letter code. {name} is the English name from the app's map data, so English needs no list.
  ///
  /// In en, this message translates to:
  /// **'{code, select, other{{name}}}'**
  String countryName(String code, String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
