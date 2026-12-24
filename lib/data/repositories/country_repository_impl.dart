import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/country_borders_data_source.dart';
import 'package:travel_wrapped/data/models/country_model.dart';
import 'package:travel_wrapped/data/models/country_outline_model.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';

/// [CountryRepository] using bundled borders, fully offline.
class CountryRepositoryImpl implements CountryRepository {
  const CountryRepositoryImpl(this._borders);

  final CountryBordersDataSource _borders;

  @override
  Future<Either<Failure, List<Country?>>> locate(List<GeoPoint> points) async {
    try {
      final models = await _borders.locate([
        for (final p in points) (p.latitude, p.longitude),
      ]);
      return Right([for (final m in models) m?.toEntity()]);
    } on GeoDataException catch (e) {
      return Left(GeoDataFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<CountryOutline>>> outlines() async {
    try {
      final models = await _borders.outlines();
      return Right([for (final m in models) m.toEntity()]);
    } on GeoDataException catch (e) {
      return Left(GeoDataFailure(e.message));
    }
  }
}
