import 'package:intl/intl.dart';
import 'package:trip_planner/entities/person.dart';
import 'package:trip_planner/entities/stop.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/database/database.dart';
import 'package:trip_planner/modules/trip/spec.dart';

/// Creates the [TripRepository] that keeps the trips in [database].
TripRepository newTripRepository(TripPlannerDatabase database) {
  return _TripRepository(database);
}

class _TripRepository implements TripRepository {
  const _TripRepository(this._database);

  final TripPlannerDatabase _database;

  // The app has no login: every trip belongs to this fixed user while the
  // trips table still has the user_id column.
  static const _localUserID = 1;

  // How the dates are saved.
  static final _dateFormat = DateFormat('d/M/yyyy');

  @override
  Future<void> createTrip(NewTrip trip) async {
    final db = await _database.database;

    await db.transaction((transaction) async {
      final tripID = await transaction.insert('trips', {
        'user_id': _localUserID,
        'title': trip.title,
        'transport': trip.transport.code,
        'start_date': _dateFormat.format(trip.stops.first.startDate),
        'end_date': _dateFormat.format(trip.stops.last.endDate),
        'map_image': trip.mapImage,
        'concluded': 0,
      });

      for (final person in trip.group) {
        await transaction.insert('persons', {
          'trip_id': tripID,
          'name': person.name,
          'age': person.age,
        });
      }

      for (final stop in trip.stops) {
        final stopID = await transaction.insert('stops', {
          'trip_id': tripID,
          'location': stop.place.name,
          'start_date': _dateFormat.format(stop.startDate),
          'end_date': _dateFormat.format(stop.endDate),
          'latitude': stop.place.position.latitude,
          'longitude': stop.place.position.longitude,
        });

        for (final experience in stop.experiences) {
          await transaction.insert('user_experiences', {
            'stop_id': stopID,
            'experience': experience.code,
          });
        }
      }
    });
  }

  @override
  Future<List<Trip>> getAllTrips() async {
    final db = await _database.database;

    final rows = await db.query(
      'trips',
      where: 'user_id = ?',
      whereArgs: [_localUserID],
    );

    final trips = <Trip>[];
    for (final row in rows) {
      final group = await db.query(
        'persons',
        where: 'trip_id = ?',
        whereArgs: [row['id']],
      );
      final stops = await db.query(
        'stops',
        where: 'trip_id = ?',
        whereArgs: [row['id']],
      );

      trips.add(
        Trip.fromMap(
          row,
          group: group.map(Person.fromMap).toList(),
          stops: stops.map(Stop.fromMap).toList(),
        ),
      );
    }

    return trips;
  }

  @override
  Future<int> updateTrip(Trip trip) async {
    final db = await _database.database;

    return await db.update(
      'trips',
      trip.toMap(),
      where: 'id = ?',
      whereArgs: [trip.id],
    );
  }

  @override
  Future<int> deleteTrip(int id) async {
    final db = await _database.database;

    return await db.delete('trips', where: 'id = ?', whereArgs: [id]);
  }
}
