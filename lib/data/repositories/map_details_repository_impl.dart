import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/map_details_data_source.dart';
import 'package:travel_wrapped/data/models/map_details_model.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/repositories/map_details_repository.dart';

/// [MapDetailsRepository] using bundled Natural Earth data, fully offline.
class MapDetailsRepositoryImpl implements MapDetailsRepository {
  const MapDetailsRepositoryImpl(this._source);

  final MapDetailsDataSource _source;

  @override
  Future<Either<Failure, MapDetails>> details() async {
    try {
      return Right((await _source.details()).toEntity());
    } on GeoDataException catch (e) {
      return Left(GeoDataFailure(e.message));
    }
  }
}
