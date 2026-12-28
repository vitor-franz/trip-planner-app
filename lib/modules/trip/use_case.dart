import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/modules/trip/spec.dart';

/// Creates the [TripUseCase] backed by [repository].
TripUseCase newTripUseCase(TripRepository repository) {
  return _TripUseCase(repository);
}

class _TripUseCase implements TripUseCase {
  const _TripUseCase(this._repository);

  final TripRepository _repository;

  @override
  NewTripStop? findOverlappingStop(
    Iterable<NewTripStop> stops,
    DateTime startDate,
    DateTime endDate,
  ) {
    for (final stop in stops) {
      if (startDate.isBefore(stop.endDate) && endDate.isAfter(stop.startDate)) {
        return stop;
      }
    }

    return null;
  }

  @override
  Future<void> createTrip(NewTrip trip) async {
    await _repository.createTrip(trip);
  }

  @override
  Future<List<Trip>> getAllTrips() async {
    return await _repository.getAllTrips();
  }

  @override
  Future<int> updateTrip(Trip trip) async {
    return await _repository.updateTrip(trip);
  }

  @override
  Future<int> deleteTrip(int id) async {
    return await _repository.deleteTrip(id);
  }
}
