// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get welcomeTitle =>
      'Превратите фото из поездок в карту путешествий ✈️';

  @override
  String get welcomeCta => 'Выбрать фото';

  @override
  String get permissionTitle => 'Мы посмотрим, где и когда сделаны ваши фото.';

  @override
  String get permissionPlace => '📍 Убуд';

  @override
  String get permissionDate => '📅 13 мар.';

  @override
  String get privacyNote => '🔒 Ваши фото остаются на телефоне.';

  @override
  String get permissionCta => 'Хорошо 👍';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get permissionDenied =>
      'Нет доступа к фото. Включите его, чтобы собрать карту.';

  @override
  String get openSettings => 'Настройки';

  @override
  String get loadingTitle => 'Ищем ваши поездки…';

  @override
  String get loadingDoneTitle => 'Готово!';

  @override
  String get seeMyTrips => 'Мои поездки 🎉';

  @override
  String get loadingEmpty =>
      'Пока не нашли фото с геолокацией. Включите её для камеры, сделайте фото в поездке и возвращайтесь!';

  @override
  String countryFound(String flag, String country) {
    return '$flag Нашли: $country';
  }

  @override
  String get yourCountriesTitle => 'Ваши страны 🌍';

  @override
  String get yourCountriesSubtitle =>
      'Нажмите, чтобы скрыть лишнее. Это можно изменить позже.';

  @override
  String get aroundHome => 'Рядом с домом 🏠';

  @override
  String get layoverHint => 'Просто пересадка?';

  @override
  String get looksGood => 'Всё верно 👍';

  @override
  String get saveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get awayFromHome => 'вдали от дома';

  @override
  String get homeQuestion => 'Вы живёте здесь? 🏠';

  @override
  String get homeConfirmedTitle => 'Ваш дом 🏠';

  @override
  String get homeNotFoundTitle => 'Не удалось найти ваш дом';

  @override
  String get homeNotFoundBody =>
      'Отметьте его на карте или пропустите. Без дома каждая поездка начинается с первого места.';

  @override
  String get homeNoneTitle => 'Дом не указан';

  @override
  String get homeNoneBody => 'Каждая поездка начинается с первого места.';

  @override
  String get homeOptionsBody =>
      'Покажите, где вы живёте, или не указывайте дом совсем.';

  @override
  String get homeYes => 'Да, это мой дом';

  @override
  String get homeNo => 'Это не мой дом';

  @override
  String get homePickOnMap => '📍 Указать на карте';

  @override
  String get homeNoneOption => 'На этих фото нет моего дома';

  @override
  String get homeSkip => 'Пропустить';

  @override
  String get homeChange => 'Изменить';

  @override
  String get homePrivacy =>
      '🔒 Остаётся на телефоне и не попадёт на карточку для сторис.';

  @override
  String get pickHomeTitle => 'Укажите, где вы живёте';

  @override
  String get pickHomeHint =>
      'Приблизьте карту и нажмите на свой город. Это останется на телефоне.';

  @override
  String get pickHomeOnWater => 'Это вода. Нажмите на сушу.';

  @override
  String get pickHomeSave => 'Это мой дом';

  @override
  String pickHomeAt(String flag, String country) {
    return 'Дом: $flag $country';
  }

  @override
  String get homeGreeting => 'Привет 👋';

  @override
  String get watchRecap => '✨ Смотреть итоги поездок';

  @override
  String get homeEmpty =>
      'Поездок пока нет. Добавьте страну, чтобы увидеть её здесь.';

  @override
  String get chooseCountries => 'Выбрать страны';

  @override
  String homeTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страны',
      many: '$countString странах',
      few: '$countString странах',
      one: '$countString стране',
    );
    return 'Вы побывали в $_temp0 🌍';
  }

  @override
  String get close => 'Закрыть';

  @override
  String get editStory => 'Изменить историю';

  @override
  String get back => 'Назад';

  @override
  String get coverTitle => 'Обложка 🖼️';

  @override
  String get changeCover => 'Сменить обложку';

  @override
  String get storyPhotosTitle => 'Фото в истории 📸';

  @override
  String storyPhotoCount(int count, int max) {
    return '$count из $max';
  }

  @override
  String get editStoryHint =>
      'Нажмите на фото, чтобы заменить его, или на ✕, чтобы убрать.';

  @override
  String get addPhoto => 'Добавить фото';

  @override
  String get removePhoto => 'Убрать фото';

  @override
  String get resetStory => 'Вернуть автоматический выбор';

  @override
  String get pickCover => 'Выберите обложку';

  @override
  String get pickPhoto => 'Выберите фото';

  @override
  String get pickerHint => 'Удерживайте фото, чтобы увидеть его крупнее.';

  @override
  String get usePhoto => 'Выбрать это фото 👍';

  @override
  String get currentCover => 'Текущая обложка';

  @override
  String get alreadyInStory => 'Уже в истории';

  @override
  String get tabTrips => 'Поездки';

  @override
  String get tabMap => 'Карта';

  @override
  String get tabDays => 'Дни';

  @override
  String get yourTrips => 'Ваши поездки';

  @override
  String get sortTrips => 'Сортировка поездок';

  @override
  String get sortNewest => 'Новые';

  @override
  String get sortOldest => 'Старые';

  @override
  String get sortLongest => 'Длинные';

  @override
  String get sortMostPlaces => 'Больше мест';

  @override
  String get mapNoTrips =>
      'Поездок пока нет. Они появятся здесь, когда вы уедете подальше от дома.';

  @override
  String get allTrips => 'Все поездки';

  @override
  String get yourPlaces => 'Ваши места 📍';

  @override
  String get closeTrip => 'Закрыть поездку';

  @override
  String tripPhoto(String place) {
    return 'Фото: $place';
  }

  @override
  String get photoUnavailable => 'Этого фото больше нет на телефоне.';

  @override
  String seeAllPhotos(String place) {
    return 'Все фото: $place';
  }

  @override
  String placePhoto(int number, String place) {
    return 'Фото $number: $place';
  }

  @override
  String get usePinPhoto => 'Показать на карте';

  @override
  String get useAutomaticPin => 'Выбирать автоматически';

  @override
  String get pinPhotoMenuTitle => 'Фото на карте';

  @override
  String get pinPhotoHint => 'Удерживайте фото, чтобы показать его на карте.';

  @override
  String get pinPhotoSet => 'Фото на карте обновлено';

  @override
  String get pinPhotoAutomatic => 'Фото на карте выбрано автоматически';

  @override
  String get onTheMap => 'На карте';

  @override
  String get pinPhotoBadge => 'показано на карте';

  @override
  String get pinPhotoSaveFailed => 'Не удалось сохранить фото для карты.';

  @override
  String pinPhotoOf(String place) {
    return 'Фото на карте: $place';
  }

  @override
  String get errorTitle => 'Ой, что-то пошло не так';

  @override
  String get retry => 'Попробовать снова';

  @override
  String get errorPhotoLibrary => 'Не удалось прочитать фото на телефоне.';

  @override
  String get errorMapData => 'Не удалось загрузить данные карты.';

  @override
  String get errorTrips => 'Не удалось загрузить ваши поездки.';

  @override
  String get errorNoCountryPhotos => 'Нет фото из этой страны.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня',
      many: '$countString дней',
      few: '$countString дня',
      one: '$countString день',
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
      other: '$countString фото',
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
      other: '$countString места',
      many: '$countString мест',
      few: '$countString места',
      one: '$countString место',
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
      other: '$countString страны',
      many: '$countString стран',
      few: '$countString страны',
      one: '$countString страна',
    );
    return '$_temp0';
  }

  @override
  String placesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'места',
      many: 'мест',
      few: 'места',
      one: 'место',
    );
    return '$_temp0';
  }

  @override
  String countriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'страны',
      many: 'стран',
      few: 'страны',
      one: 'страна',
    );
    return '$_temp0';
  }

  @override
  String km(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString км';
  }

  @override
  String get kmLabel => 'км';

  @override
  String tripTitleTwo(String a, String b) {
    return '$a и $b';
  }

  @override
  String tripTitleThree(String a, String b, String c) {
    return '$a, $b и $c';
  }

  @override
  String tripTitleMore(String a, String b) {
    return '$a, $b и другие';
  }

  @override
  String dayOfMonth(String month, int day) {
    return '$day $month';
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
    return '$date $year';
  }

  @override
  String daysInMonth(String month, int from, int to) {
    return '$from – $to $month';
  }

  @override
  String daysInMonthShort(String month, int from, int to) {
    return '$from–$to $month';
  }

  @override
  String dateSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String countryName(String code, String name) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'AD': 'Андорра',
      'AE': 'ОАЭ',
      'AF': 'Афганистан',
      'AG': 'Антигуа и Барбуда',
      'AI': 'Ангилья',
      'AL': 'Албания',
      'AM': 'Армения',
      'AO': 'Ангола',
      'AQ': 'Антарктида',
      'AR': 'Аргентина',
      'AS': 'Американское Самоа',
      'AT': 'Австрия',
      'AU': 'Австралия',
      'AW': 'Аруба',
      'AX': 'Аландские острова',
      'AZ': 'Азербайджан',
      'BA': 'Босния и Герцеговина',
      'BB': 'Барбадос',
      'BD': 'Бангладеш',
      'BE': 'Бельгия',
      'BF': 'Буркина-Фасо',
      'BG': 'Болгария',
      'BH': 'Бахрейн',
      'BI': 'Бурунди',
      'BJ': 'Бенин',
      'BL': 'Сен-Бартелеми',
      'BM': 'Бермудские острова',
      'BN': 'Бруней',
      'BO': 'Боливия',
      'BR': 'Бразилия',
      'BS': 'Багамские острова',
      'BT': 'Бутан',
      'BW': 'Ботсвана',
      'BY': 'Беларусь',
      'BZ': 'Белиз',
      'CA': 'Канада',
      'CD': 'ДР Конго',
      'CF': 'ЦАР',
      'CG': 'Республика Конго',
      'CH': 'Швейцария',
      'CI': 'Кот-д’Ивуар',
      'CK': 'Острова Кука',
      'CL': 'Чили',
      'CM': 'Камерун',
      'CN': 'Китай',
      'CO': 'Колумбия',
      'CR': 'Коста-Рика',
      'CU': 'Куба',
      'CV': 'Кабо-Верде',
      'CW': 'Кюрасао',
      'CY': 'Кипр',
      'CZ': 'Чехия',
      'DE': 'Германия',
      'DJ': 'Джибути',
      'DK': 'Дания',
      'DM': 'Доминика',
      'DO': 'Доминиканская Республика',
      'DZ': 'Алжир',
      'EC': 'Эквадор',
      'EE': 'Эстония',
      'EG': 'Египет',
      'EH': 'Западная Сахара',
      'ER': 'Эритрея',
      'ES': 'Испания',
      'ET': 'Эфиопия',
      'FI': 'Финляндия',
      'FJ': 'Фиджи',
      'FK': 'Фолклендские острова',
      'FM': 'Микронезия',
      'FO': 'Фарерские острова',
      'FR': 'Франция',
      'GA': 'Габон',
      'GB': 'Великобритания',
      'GD': 'Гренада',
      'GE': 'Грузия',
      'GG': 'Гернси',
      'GH': 'Гана',
      'GL': 'Гренландия',
      'GM': 'Гамбия',
      'GN': 'Гвинея',
      'GQ': 'Экваториальная Гвинея',
      'GR': 'Греция',
      'GS': 'Южная Георгия и Южные Сандвичевы острова',
      'GT': 'Гватемала',
      'GU': 'Гуам',
      'GW': 'Гвинея-Бисау',
      'GY': 'Гайана',
      'HK': 'Гонконг',
      'HM': 'Острова Херд и Макдональд',
      'HN': 'Гондурас',
      'HR': 'Хорватия',
      'HT': 'Гаити',
      'HU': 'Венгрия',
      'ID': 'Индонезия',
      'IE': 'Ирландия',
      'IL': 'Израиль',
      'IM': 'Остров Мэн',
      'IN': 'Индия',
      'IO': 'Британская территория в Индийском океане',
      'IQ': 'Ирак',
      'IR': 'Иран',
      'IS': 'Исландия',
      'IT': 'Италия',
      'JE': 'Джерси',
      'JM': 'Ямайка',
      'JO': 'Иордания',
      'JP': 'Япония',
      'KE': 'Кения',
      'KG': 'Кыргызстан',
      'KH': 'Камбоджа',
      'KI': 'Кирибати',
      'KM': 'Коморы',
      'KN': 'Сент-Китс и Невис',
      'KP': 'Северная Корея',
      'KR': 'Южная Корея',
      'KW': 'Кувейт',
      'KY': 'Каймановы острова',
      'KZ': 'Казахстан',
      'LA': 'Лаос',
      'LB': 'Ливан',
      'LC': 'Сент-Люсия',
      'LI': 'Лихтенштейн',
      'LK': 'Шри-Ланка',
      'LR': 'Либерия',
      'LS': 'Лесото',
      'LT': 'Литва',
      'LU': 'Люксембург',
      'LV': 'Латвия',
      'LY': 'Ливия',
      'MA': 'Марокко',
      'MC': 'Монако',
      'MD': 'Молдова',
      'ME': 'Черногория',
      'MF': 'Сен-Мартен',
      'MG': 'Мадагаскар',
      'MH': 'Маршалловы острова',
      'MK': 'Северная Македония',
      'ML': 'Мали',
      'MM': 'Мьянма',
      'MN': 'Монголия',
      'MO': 'Макао',
      'MP': 'Северные Марианские острова',
      'MR': 'Мавритания',
      'MS': 'Монтсеррат',
      'MT': 'Мальта',
      'MU': 'Маврикий',
      'MV': 'Мальдивы',
      'MW': 'Малави',
      'MX': 'Мексика',
      'MY': 'Малайзия',
      'MZ': 'Мозамбик',
      'NA': 'Намибия',
      'NC': 'Новая Каледония',
      'NE': 'Нигер',
      'NF': 'Остров Норфолк',
      'NG': 'Нигерия',
      'NI': 'Никарагуа',
      'NL': 'Нидерланды',
      'NO': 'Норвегия',
      'NP': 'Непал',
      'NR': 'Науру',
      'NU': 'Ниуэ',
      'NZ': 'Новая Зеландия',
      'OM': 'Оман',
      'PA': 'Панама',
      'PE': 'Перу',
      'PF': 'Французская Полинезия',
      'PG': 'Папуа – Новая Гвинея',
      'PH': 'Филиппины',
      'PK': 'Пакистан',
      'PL': 'Польша',
      'PM': 'Сен-Пьер и Микелон',
      'PN': 'Острова Питкэрн',
      'PR': 'Пуэрто-Рико',
      'PS': 'Палестина',
      'PT': 'Португалия',
      'PW': 'Палау',
      'PY': 'Парагвай',
      'QA': 'Катар',
      'RO': 'Румыния',
      'RS': 'Сербия',
      'RU': 'Россия',
      'RW': 'Руанда',
      'SA': 'Саудовская Аравия',
      'SB': 'Соломоновы острова',
      'SC': 'Сейшельские острова',
      'SD': 'Судан',
      'SE': 'Швеция',
      'SG': 'Сингапур',
      'SH': 'Остров Святой Елены',
      'SI': 'Словения',
      'SK': 'Словакия',
      'SL': 'Сьерра-Леоне',
      'SM': 'Сан-Марино',
      'SN': 'Сенегал',
      'SO': 'Сомали',
      'SR': 'Суринам',
      'SS': 'Южный Судан',
      'ST': 'Сан-Томе и Принсипи',
      'SV': 'Сальвадор',
      'SX': 'Синт-Мартен',
      'SY': 'Сирия',
      'SZ': 'Эсватини',
      'TC': 'Тёркс и Кайкос',
      'TD': 'Чад',
      'TF': 'Французские Южные территории',
      'TG': 'Того',
      'TH': 'Таиланд',
      'TJ': 'Таджикистан',
      'TL': 'Восточный Тимор',
      'TM': 'Туркменистан',
      'TN': 'Тунис',
      'TO': 'Тонга',
      'TR': 'Турция',
      'TT': 'Тринидад и Тобаго',
      'TV': 'Тувалу',
      'TW': 'Тайвань',
      'TZ': 'Танзания',
      'UA': 'Украина',
      'UG': 'Уганда',
      'US': 'США',
      'UY': 'Уругвай',
      'UZ': 'Узбекистан',
      'VA': 'Ватикан',
      'VC': 'Сент-Винсент и Гренадины',
      'VE': 'Венесуэла',
      'VG': 'Британские Виргинские острова',
      'VI': 'Американские Виргинские острова',
      'VN': 'Вьетнам',
      'VU': 'Вануату',
      'WF': 'Уоллис и Футуна',
      'WS': 'Самоа',
      'XK': 'Косово',
      'YE': 'Йемен',
      'ZA': 'ЮАР',
      'ZM': 'Замбия',
      'ZW': 'Зимбабве',
      'other': '$name',
    });
    return '$_temp0';
  }
}
