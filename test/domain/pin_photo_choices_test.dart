import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';

import '../fakes/fake_repositories.dart';

void main() {
  const nhaTrang = ['n1', 'n2', 'n3'];
  const hanoi = ['h1', 'h2'];

  test('a place uses the newest choice among its photos', () {
    const choices = PinPhotoChoices(['n1', 'h2', 'n3']);
    expect(choices.forPlace(nhaTrang), 'n3');
    expect(choices.forPlace(hanoi), 'h2');
    expect(choices.forPlace(const ['x']), isNull);
  });

  test('choosing replaces only that place', () {
    const choices = PinPhotoChoices(['n1', 'h2']);
    expect(choices.choose(nhaTrang, 'n2').ids, ['h2', 'n2']);
    expect(choices.choose(nhaTrang, null).ids, ['h2']);
  });

  test('SetPinPhotoUseCase saves and returns the new choices', () async {
    final repo = FakePinPhotoRepository(const PinPhotoChoices(['h1']));
    final result = await SetPinPhotoUseCase(repo)(
      const SetPinPhotoParams(nhaTrang, 'n2'),
    );

    expect(result.toNullable()?.ids, ['h1', 'n2']);
    expect(repo.saved.ids, ['h1', 'n2']);
  });
}
