import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/scan_photo_library.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';

import '../fakes/fake_repositories.dart';

/// Loading cubit frozen in one state, so the page can be laid out as-is.
class SeededLoadingCubit extends LoadingCubit {
  SeededLoadingCubit(LoadingState seed)
    : super(
        ScanPhotoLibraryUseCase(
          FakePhotoRepository(),
          FakeCountryRepository(const {}),
          FakeScanRepository(),
          FakePreferencesRepository(),
        ),
        GetPhotoThumbnailUseCase(FakePhotoRepository()),
      ) {
    emit(seed);
  }
}
