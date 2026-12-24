/// Every route path in the app.
class AppRoutes {
  AppRoutes._();

  static const welcome = '/';
  static const permission = '/permission';
  static const loading = '/loading';
  static const yourCountries = '/countries';
  static const pickHome = '/countries/home';
  static const home = '/home';
  static const map = '/map';
  static const photos = '/photos';
  static const gallery = '/gallery';
  static const recap = '/recap';
  static const countryStory = '/story/:code';

  static const editStory = '/story/:code/edit';

  static String countryStoryPath(String code) => '/story/$code';
  static String editStoryPath(String code) => '/story/$code/edit';
}
