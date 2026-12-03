/// Paths of bundled image assets.
class AppImages {
  AppImages._();

  static const _root = 'assets/images';

  static const welcomeBali = '$_root/welcome_bali.jpg';
  static const welcomeThailand = '$_root/welcome_thailand.jpg';
  static const welcomeMalaysia = '$_root/welcome_malaysia.jpg';
  static const permissionUbud = '$_root/permission_ubud.jpg';
  static const loadingBeach = '$_root/loading_beach.jpg';
  static const loadingFood = '$_root/loading_food.jpg';
  static const loadingRiver = '$_root/loading_river.jpg';
  static const loadingGrill = '$_root/loading_grill.jpg';

  /// Shown on the Loading card until the first country is found.
  static const loadingCycle = [
    loadingBeach,
    loadingFood,
    loadingRiver,
    loadingGrill,
  ];
}
