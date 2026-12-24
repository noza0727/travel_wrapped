import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/data/models/library_photo_model.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';

/// One page of gallery photos plus overall progress.
typedef PhotoPage = ({List<LibraryPhotoModel> photos, int scanned, int total});

/// Talks to the device photo library through photo_manager.
/// Only reads metadata and thumbnails; images are never copied or uploaded.
abstract class PhotoLibraryDataSource {
  /// Shows the OS permission prompt if needed. Throws [PhotoLibraryException].
  Future<PhotoAccess> requestAccess();

  /// Opens the OS settings page. Throws [PhotoLibraryException].
  Future<void> openSettings();

  /// Reads date and GPS of every image, page by page, newest first.
  /// Throws [PhotoLibraryException].
  Stream<PhotoPage> readLibrary();

  /// JPEG thumbnail bytes; [small] for map pins. Throws
  /// [PhotoLibraryException] if unavailable.
  Future<Uint8List> thumbnail(String photoId, {bool small = false});

  /// Screen-sized JPEG bytes. Throws [PhotoInCloudException] if the photo is
  /// only in iCloud and can't be downloaded, else [PhotoLibraryException] if
  /// unavailable.
  Future<Uint8List> screenPhoto(String photoId);
}

/// [PhotoLibraryDataSource] backed by the `photo_manager` plugin.
class PhotoLibraryDataSourceImpl implements PhotoLibraryDataSource {
  const PhotoLibraryDataSourceImpl();

  // Images only, plus media location so GPS EXIF is readable on Android 10+.
  static const _requestOption = PermissionRequestOption(
    androidPermission: AndroidPermission(
      type: RequestType.image,
      mediaLocation: true,
    ),
  );

  static const _pageSize = 200;
  static const _thumbnailSize = ThumbnailSize(480, 600);

  /// Map pins are ~38 px; 120 px stays sharp at 3x density.
  static const _smallThumbnailSize = ThumbnailSize.square(120);

  /// Fills a 3x-density phone screen without decoding the full original.
  static const _screenSize = ThumbnailSize(1290, 2796);

  /// JPEG quality: looks the same on a phone as 100, at a fraction of the
  /// bytes to encode, pass to Dart and decode.
  static const _jpegQuality = 85;

  @override
  Future<PhotoAccess> requestAccess() => _guard(() async {
    final state = await PhotoManager.requestPermissionExtend(
      requestOption: _requestOption,
    );
    return switch (state) {
      PermissionState.authorized => PhotoAccess.granted,
      PermissionState.limited => PhotoAccess.limited,
      PermissionState.notDetermined ||
      PermissionState.restricted ||
      PermissionState.denied => PhotoAccess.denied,
    };
  });

  @override
  Future<void> openSettings() => _guard(PhotoManager.openSetting);

  @override
  Stream<PhotoPage> readLibrary() async* {
    final paths = await _guard(
      () =>
          PhotoManager.getAssetPathList(type: RequestType.image, onlyAll: true),
    );
    if (paths.isEmpty) {
      yield (photos: const [], scanned: 0, total: 0);
      return;
    }
    final all = paths.first;
    final total = await _guard(() => all.assetCountAsync);
    var scanned = 0;
    for (var page = 0; scanned < total; page++) {
      final assets = await _guard(
        () => all.getAssetListPaged(page: page, size: _pageSize),
      );
      if (assets.isEmpty) break;
      final photos = await _guard(() => Future.wait(assets.map(_toModel)));
      scanned += assets.length;
      yield (photos: photos, scanned: scanned, total: total);
    }
  }

  @override
  Future<Uint8List> thumbnail(String photoId, {bool small = false}) =>
      _image(photoId, small ? _smallThumbnailSize : _thumbnailSize);

  @override
  Future<Uint8List> screenPhoto(String photoId) async {
    try {
      return await _image(photoId, _screenSize);
    } on PhotoLibraryException catch (e) {
      if (await _isOnlyInCloud(photoId)) throw PhotoInCloudException(e.message);
      rethrow;
    }
  }

  /// Whether the photo is still in the gallery but its file isn't on the
  /// phone. Always false on Android, where gallery photos are local.
  Future<bool> _isOnlyInCloud(String photoId) => _guard(() async {
    final asset = await AssetEntity.fromId(photoId);
    return asset != null && !await asset.isLocallyAvailable();
  });

  Future<Uint8List> _image(String photoId, ThumbnailSize size) =>
      _guard(() async {
        final asset = await AssetEntity.fromId(photoId);
        final bytes = await asset?.thumbnailDataWithSize(
          size,
          quality: _jpegQuality,
        );
        if (bytes == null) throw const PhotoLibraryException('No image');
        return bytes;
      });

  Future<LibraryPhotoModel> _toModel(AssetEntity asset) async {
    var latLng = asset.latLng;
    // Android 10+ keeps GPS out of MediaStore; it must be read from EXIF.
    if (_isMissing(latLng) && defaultTargetPlatform == TargetPlatform.android) {
      latLng = await asset.latlngAsync();
    }
    final hasLocation = !_isMissing(latLng);
    return LibraryPhotoModel(
      id: asset.id,
      takenAtMs: asset.createDateTime.millisecondsSinceEpoch,
      latitude: hasLocation ? latLng!.latitude : null,
      longitude: hasLocation ? latLng!.longitude : null,
    );
  }

  /// No GPS is reported as null or as exactly (0, 0).
  static bool _isMissing(LatLng? l) =>
      l == null || (l.latitude == 0 && l.longitude == 0);

  static Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on PlatformException catch (e) {
      throw PhotoLibraryException(e.message ?? e.code);
    }
  }
}
