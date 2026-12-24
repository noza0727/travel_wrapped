import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travel_wrapped/data/datasources/country_borders_data_source.dart';
import 'package:travel_wrapped/data/datasources/map_details_data_source.dart';
import 'package:travel_wrapped/data/datasources/photo_library_data_source.dart';
import 'package:travel_wrapped/data/datasources/preferences_data_source.dart';
import 'package:travel_wrapped/data/datasources/scan_cache_data_source.dart';
import 'package:travel_wrapped/data/repositories/country_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/map_details_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/photo_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/pin_photo_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/preferences_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/scan_repository_impl.dart';
import 'package:travel_wrapped/data/repositories/story_edits_repository_impl.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/repositories/map_details_repository.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/repositories/pin_photo_repository.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';
import 'package:travel_wrapped/domain/usecases/find_country.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_country_story.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/get_travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/domain/usecases/open_photo_settings.dart';
import 'package:travel_wrapped/domain/usecases/request_photo_access.dart';
import 'package:travel_wrapped/domain/usecases/save_story_edits.dart';
import 'package:travel_wrapped/domain/usecases/save_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/scan_photo_library.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/pages/place_gallery_page.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/pages/photo_viewer_page.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_cubit.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_cubit.dart';
import 'package:geocoding/geocoding.dart';
import 'package:travel_wrapped/data/datasources/place_name_data_source.dart';
import 'package:travel_wrapped/data/repositories/place_name_repository_impl.dart';
import 'package:travel_wrapped/domain/repositories/place_name_repository.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';

/// Global service locator.
final getIt = GetIt.instance;

/// Registers all dependencies, layer by layer.
Future<void> configureDependencies() async {
  _registerCore();
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerBlocs();
}

void _registerCore() {
  // Lazy: created on first use, after Flutter has registered the plugin.
  getIt.registerLazySingleton<SharedPreferencesAsync>(
    SharedPreferencesAsync.new,
  );
}

void _registerDataSources() {
  getIt
    ..registerLazySingleton<PhotoLibraryDataSource>(
      () => const PhotoLibraryDataSourceImpl(),
    )
    ..registerLazySingleton<CountryBordersDataSource>(
      () => CountryBordersDataSourceImpl(rootBundle),
    )
    ..registerLazySingleton<MapDetailsDataSource>(
      () => MapDetailsDataSourceImpl(rootBundle),
    )
    ..registerLazySingleton<ScanCacheDataSource>(ScanMemoryDataSource.new)
    ..registerLazySingleton<PreferencesDataSource>(
      () => SharedPreferencesDataSource(getIt()),
    )
    // Temporary on-device place names; see docs/backend-migration.md.
    ..registerLazySingleton<PlaceNameDataSource>(
      () => GeocodingPlaceNameDataSource(Geocoding()),
    )
    ..registerLazySingleton<PlaceNameCacheDataSource>(
      () => SharedPreferencesPlaceNameCache(getIt()),
    );
}

void _registerRepositories() {
  getIt
    ..registerLazySingleton<PhotoRepository>(() => PhotoRepositoryImpl(getIt()))
    ..registerLazySingleton<CountryRepository>(
      () => CountryRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<MapDetailsRepository>(
      () => MapDetailsRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<ScanRepository>(() => ScanRepositoryImpl(getIt()))
    ..registerLazySingleton<PreferencesRepository>(
      () => PreferencesRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<StoryEditsRepository>(
      () => StoryEditsRepositoryImpl(getIt()),
    )
    // Temporary on-device pin photos; see docs/backend-migration.md.
    ..registerLazySingleton<PinPhotoRepository>(
      () => PinPhotoRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<PlaceNameRepository>(
      () => PlaceNameRepositoryImpl(getIt(), getIt()),
    );
}

void _registerUseCases() {
  getIt
    ..registerFactory(() => RequestPhotoAccessUseCase(getIt()))
    ..registerFactory(() => OpenPhotoSettingsUseCase(getIt()))
    ..registerFactory(
      () => ScanPhotoLibraryUseCase(getIt(), getIt(), getIt(), getIt()),
    )
    ..registerFactory(() => GetPhotoThumbnailUseCase(getIt()))
    ..registerFactory(() => GetPlaceNamesUseCase(getIt(), getIt()))
    ..registerFactory(() => GetLatestScanUseCase(getIt()))
    ..registerFactory(() => GetTripPreferencesUseCase(getIt()))
    ..registerFactory(() => SaveTripPreferencesUseCase(getIt()))
    ..registerFactory(() => GetTripsUseCase(getIt(), getIt(), getIt()))
    ..registerFactory(() => BuildJourneysUseCase(getIt(), getIt()))
    ..registerFactory(() => GetScreenPhotoUseCase(getIt()))
    ..registerFactory(() => GetCountryAlbumUseCase(getIt(), getIt()))
    ..registerFactory(() => GetCountryStoryUseCase(getIt()))
    ..registerFactory(() => SaveStoryEditsUseCase(getIt()))
    ..registerFactory(() => ChooseHomeUseCase(getIt(), getIt(), getIt()))
    ..registerFactory(() => GetCountryOutlinesUseCase(getIt()))
    ..registerFactory(() => GetMapDetailsUseCase(getIt()))
    ..registerFactory(() => FindCountryUseCase(getIt()))
    ..registerFactory(() => GetPinPhotosUseCase(getIt()))
    ..registerFactory(
      () => GetTravelRecapUseCase(getIt(), getIt(), getIt(), getIt()),
    )
    ..registerFactory(() => SetPinPhotoUseCase(getIt()));
}

void _registerBlocs() {
  getIt
    ..registerFactory(() => PermissionCubit(getIt(), getIt()))
    ..registerFactory(() => LoadingCubit(getIt(), getIt()))
    ..registerFactory(
      () => YourCountriesCubit(
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
      ),
    )
    ..registerFactory(() => PickHomeCubit(getIt(), getIt(), getIt(), getIt()))
    ..registerFactory(() => HomeCubit(getIt(), getIt()))
    ..registerFactory(
      () => TripMapCubit(
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt(),
      ),
    )
    ..registerFactory(() => CountryStoryCubit(getIt(), getIt(), getIt()))
    ..registerFactory(
      () => RecapCubit(getIt(), getIt(), getIt(), getIt(), getIt()),
    )
    ..registerFactoryParam<PlaceGalleryCubit, PlaceGalleryArgs, void>(
      (args, _) => PlaceGalleryCubit(
        getIt(),
        getIt(),
        getIt(),
        args.photoIds,
        args.automaticPinId,
      ),
    )
    ..registerFactoryParam<PhotoViewerCubit, PhotoViewerArgs, void>(
      (args, _) => PhotoViewerCubit(
        getIt(),
        getIt(),
        photoIds: args.photoIds,
        index: args.index,
        pinPhotoId: args.pinPhotoId,
      ),
    )
    ..registerFactory(() => EditStoryCubit(getIt(), getIt(), getIt(), getIt()));
}
