/// How much of the photo library the user has let the app read.
enum PhotoAccess {
  /// Every photo can be read.
  granted,

  /// Only photos the user picked can be read (iOS / Android 14 partial access).
  limited,

  /// No photos can be read.
  denied;

  /// Whether the app can read at least some photos.
  bool get canRead => this != PhotoAccess.denied;
}
