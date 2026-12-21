import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/data/datasources/short_place_name.dart';

void main() {
  test('drops admin words around names', () {
    expect(shortPlaceName('Kabupaten Buleleng'), 'Buleleng');
    expect(shortPlaceName('Mueang Phuket District'), 'Phuket');
    expect(shortPlaceName('Chang Wat Krabi'), 'Krabi');
    expect(shortPlaceName('Gianyar Regency'), 'Gianyar');
  });

  test('keeps city names and names that would end up empty', () {
    expect(shortPlaceName('Kota Kinabalu'), 'Kota Kinabalu');
    expect(shortPlaceName('Denpasar'), 'Denpasar');
    expect(shortPlaceName('District'), 'District');
    expect(shortPlaceName('Mueang'), 'Mueang');
  });
}
