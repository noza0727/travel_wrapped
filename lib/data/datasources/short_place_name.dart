/// Drops admin words from geocoder names, so pins say "Buleleng" rather
/// than "Kabupaten Buleleng" and "Phuket" rather than "Mueang Phuket
/// District". A name that would end up empty stays as it was.
///
/// "Kota" is kept: it is part of real city names (Kota Kinabalu).
String shortPlaceName(String name) {
  var short = name.trim();
  for (final prefix in _prefixes) {
    if (short.toLowerCase().startsWith('${prefix.toLowerCase()} ')) {
      short = short.substring(prefix.length + 1).trimLeft();
    }
  }
  for (final suffix in _suffixes) {
    if (short.toLowerCase().endsWith(' ${suffix.toLowerCase()}')) {
      short = short.substring(0, short.length - suffix.length - 1).trimRight();
    }
  }
  return short.isEmpty ? name : short;
}

/// Words before a name, in the order they appear ("Chang Wat Mueang ...").
const _prefixes = [
  'Kabupaten',
  'Kecamatan',
  'Provinsi',
  'Chang Wat',
  'Amphoe',
  'Mueang',
  'Khet',
  'Tambon',
];

const _suffixes = [
  'Subdistrict',
  'District',
  'Regency',
  'Province',
  'Prefecture',
  'Municipality',
];
