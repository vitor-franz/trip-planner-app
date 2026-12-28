import 'package:trip_planner/entities/trip.dart';

/// Defines the interface for managing trips.
abstract interface class TripUseCase {
  /// Finds which of [stops] the period from [startDate] to [endDate] overlaps, or
  /// null when it is free. A stop may start on the day another one ends.
  NewTripStop? findOverlappingStop(
    Iterable<NewTripStop> stops,
    DateTime startDate,
    DateTime endDate,
  );

  /// Creates [trip], with its group and stops.
  Future<void> createTrip(NewTrip trip);

  /// Gets all trips, with their groups and stops.
  Future<List<Trip>> getAllTrips();

  /// Updates the trip with the id of [trip], without its group and stops.
  /// Returns how many trips were changed.
  Future<int> updateTrip(Trip trip);

  /// Deletes the trip with the given [id]. Returns how many were deleted.
  Future<int> deleteTrip(int id);
}

/// Defines the contract for reading and saving the trips on the device.
abstract interface class TripRepository {
  /// Creates [trip], with its group and stops. If something can't be saved,
  /// nothing is.
  Future<void> createTrip(NewTrip trip);

  /// Gets all trips, with their groups and stops.
  Future<List<Trip>> getAllTrips();

  /// Updates the trip with the id of [trip], without its group and stops.
  /// Returns how many trips were changed.
  Future<int> updateTrip(Trip trip);

  /// Deletes the trip with the given [id]. Returns how many were deleted.
  Future<int> deleteTrip(int id);
}
