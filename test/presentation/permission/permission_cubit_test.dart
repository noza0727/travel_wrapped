import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';
import 'package:travel_wrapped/domain/usecases/open_photo_settings.dart';
import 'package:travel_wrapped/domain/usecases/request_photo_access.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_cubit.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_state.dart';

import '../../fakes/fake_repositories.dart';

PermissionCubit _cubit(Either<Failure, PhotoAccess> result) {
  final repo = FakePhotoRepository(access: result);
  return PermissionCubit(
    RequestPhotoAccessUseCase(repo),
    OpenPhotoSettingsUseCase(repo),
  );
}

Future<List<PermissionState>> _statesAfterRequest(PermissionCubit cubit) async {
  final states = <PermissionState>[];
  final sub = cubit.stream.listen(states.add);
  await cubit.requestAccess();
  await Future<void>.delayed(Duration.zero);
  await sub.cancel();
  await cubit.close();
  return states;
}

void main() {
  test('full access → requesting, granted', () async {
    final states = await _statesAfterRequest(
      _cubit(const Right(PhotoAccess.granted)),
    );
    expect(states, const [
      PermissionState.requesting(),
      PermissionState.granted(),
    ]);
  });

  test('limited access still counts as granted', () async {
    final states = await _statesAfterRequest(
      _cubit(const Right(PhotoAccess.limited)),
    );
    expect(states.last, const PermissionState.granted());
  });

  test('denied → requesting, denied', () async {
    final states = await _statesAfterRequest(
      _cubit(const Right(PhotoAccess.denied)),
    );
    expect(states, const [
      PermissionState.requesting(),
      PermissionState.denied(),
    ]);
  });

  test('failure → error with message', () async {
    final states = await _statesAfterRequest(
      _cubit(const Left(PhotoLibraryFailure('boom'))),
    );
    expect(
      states.last,
      const PermissionState.error(PhotoLibraryFailure('boom')),
    );
  });
}
