import 'dart:async';
import 'dart:collection';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/scan_photo_library.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';

/// Runs the library scan and reveals found countries one at a time.
///
/// Countries are only revealed once home is known (or the scan is done),
/// so the user's home country is never announced as a trip.
class LoadingCubit extends Cubit<LoadingState> {
  LoadingCubit(this._scan, this._thumbnail)
    : super(const LoadingState.initial());

  final ScanPhotoLibraryUseCase _scan;
  final GetPhotoThumbnailUseCase _thumbnail;

  /// Pause between two "… found!" chips, matching the design's rhythm.
  static const revealInterval = Duration(milliseconds: 900);

  StreamSubscription<Either<Failure, LibraryScan>>? _subscription;
  Timer? _revealTimer;
  final _pending = Queue<CountryVisit>();
  final _queuedCodes = <String>{};
  var _currentCodes = <String>{};
  final _found = <FoundCountry>[];
  var _photoCount = 0;
  var _scanComplete = false;
  var _homeKnown = false;
  var _revealing = false;

  /// Starts (or restarts) scanning the photo library.
  void start() {
    _reset();
    emit(const LoadingState.scanning(photoCount: 0, found: []));
    _subscription = _scan(const NoParams()).listen(_onScan);
    _revealTimer = Timer.periodic(revealInterval, (_) => _revealNext());
  }

  void _onScan(Either<Failure, LibraryScan> result) {
    result.match(
      (failure) {
        _stop();
        emit(LoadingState.error(failure.message));
      },
      (scan) {
        _photoCount = scan.scanned;
        _scanComplete = scan.isComplete;
        _homeKnown = scan.home != null;
        _currentCodes = {for (final v in scan.visits) v.country.code};
        if (_homeKnown || _scanComplete) {
          for (final visit in scan.visits) {
            if (_queuedCodes.add(visit.country.code)) _pending.add(visit);
          }
        }
        _emitProgress();
      },
    );
  }

  Future<void> _revealNext() async {
    if (_revealing) return;
    if (_pending.isEmpty) {
      if (_scanComplete) _finish();
      return;
    }
    final visit = _pending.removeFirst();
    // Turned out to be home-only after more photos were read.
    if (!_currentCodes.contains(visit.country.code)) return;
    _revealing = true;
    final thumb = await _thumbnail(PhotoIdParams(visit.coverPhotoId));
    _revealing = false;
    if (isClosed) return;
    _found.add(
      FoundCountry(country: visit.country, thumbnail: thumb.toNullable()),
    );
    _emitProgress();
  }

  void _emitProgress() {
    if (state is! LoadingScanning) return;
    emit(
      LoadingState.scanning(
        photoCount: _photoCount,
        found: List.unmodifiable(_found),
      ),
    );
  }

  void _finish() {
    _stop();
    emit(
      _found.isEmpty && !_homeKnown
          ? const LoadingState.empty()
          : LoadingState.done(
              photoCount: _photoCount,
              found: List.unmodifiable(_found),
            ),
    );
  }

  void _stop() {
    _revealTimer?.cancel();
    _subscription?.cancel();
  }

  void _reset() {
    _stop();
    _pending.clear();
    _queuedCodes.clear();
    _found.clear();
    _photoCount = 0;
    _currentCodes = {};
    _scanComplete = false;
    _homeKnown = false;
    _revealing = false;
  }

  @override
  Future<void> close() {
    _stop();
    return super.close();
  }
}
