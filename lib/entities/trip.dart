import 'dart:typed_data';

import 'package:trip_planner/entities/person.dart';
import 'package:trip_planner/entities/place.dart';
import 'package:trip_planner/entities/stop.dart';

/// Represents the transports of a trip.
enum Transport {
  /// Represents a car.
  car('Car'),

  /// Represents a motorcycle.
  motorcycle('Motorcycle'),

  /// Represents a bus.
  bus('Bus'),

  /// Represents an airplane.
  airplane('Airplane'),

  /// Represents a ship.
  ship('Ship');

  /// Standard constructor.
  const Transport(this.code);

  /// How the transport is saved in the trip.
  final String code;

  /// Whether the transport goes by road.
  bool get usesRoads => switch (this) {
    .car || .motorcycle || .bus => true,
    .airplane || .ship => false,
  };
}

/// Represents a trip being created, with what the user fills in the form.
final class NewTrip {
  /// Standard constructor.
  const NewTrip({
    required this.title,
    required this.transport,
    required this.group,
    required this.stops,
    required this.mapImage,
  });

  /// Title of the trip.
  final String title;

  /// How the group travels.
  final Transport transport;

  /// The people of the trip.
  final List<NewTripPerson> group;

  /// The stops, in the order of the trip. There is at least one: the trip
  /// starts with the first and ends with the last.
  final List<NewTripStop> stops;

  /// Picture of the map with the stops, null if it couldn't be taken.
  final Uint8List? mapImage;
}

/// Represents a person of a [NewTrip].
final class NewTripPerson {
  /// Standard constructor.
  const NewTripPerson({required this.name, required this.age});

  /// Name of the person.
  final String name;

  /// Age of the person, in years.
  final int age;
}

/// What the user can want to experience in a stop.
enum Experience {
  /// Getting to know a different culture.
  differentCulture('DifferentCulture'),

  /// Trying other cuisines.
  alternativeCuisines('AlternativeCuisines'),

  /// Visiting historical sites.
  historicalSites('HistoricalSites'),

  /// Visiting local establishments.
  localEstablishments('LocalEstablishments'),

  /// Contact with nature.
  nature('Nature');

  /// Standard constructor.
  const Experience(this.code);

  /// How the experience is saved.
  final String code;
}

/// Represents a stop of a [NewTrip].
final class NewTripStop {
  /// Standard constructor.
  const NewTripStop({
    required this.place,
    required this.startDate,
    required this.endDate,
    required this.experiences,
  });

  /// Where the stop is.
  final Place place;

  /// Day of arrival.
  final DateTime startDate;

  /// Day of departure.
  final DateTime endDate;

  /// What the user wants to experience there; may be empty.
  final Set<Experience> experiences;
}

// Trip's Model, of the screens not redesigned yet
class Trip {
  final int? id; // Trip's ID [Auto Increment]
  final int? user_id; // User's ID [Related to Trip]
  final String title;
  final String transport;
  final String start_date;
  final String end_date;
  final Uint8List? map_image;
  final bool concluded;
  final List<Person>? group;
  final List<Stop>? stops;

  Trip({ this.id, this.user_id, required this.title, required this.transport, required this.start_date, required this.end_date, this.map_image, required this.concluded, this.group, this.stops });

  // Transforms Trip in Map<String, dynamic>
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': user_id,
      'title': title,
      'transport': transport,
      'start_date': start_date,
      'end_date': end_date,
      'map_image': map_image,
      'concluded': concluded ? 1 : 0, // Transforms in Int
    };
  }

  // Transforms Map<String, dynamic> in Trip
  factory Trip.fromMap(Map<String, dynamic> map, { List<Person>? group, List<Stop>? stops }) {
    return Trip(
      id: map['id'],
      user_id: map['user_id'],
      title: map['title'],
      transport: map['transport'],
      start_date: map['start_date'],
      end_date: map['end_date'],
      map_image: map['map_image'],
      concluded: map['concluded'] == 1, // Transforms in Bool
      group: group,
      stops: stops,
    );
  }
}