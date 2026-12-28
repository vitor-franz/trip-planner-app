import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';
import 'package:trip_planner/logger.dart';

/// Represents the state for the trip register screen, with everything of the
/// new trip. The map screen also uses it, to change the stops.
class TripRegisterState with ChangeNotifier {
  /// Standard constructor.
  TripRegisterState() {
    // The error messages follow what is typed.
    titleController.addListener(notifyListeners);
    nameController.addListener(notifyListeners);
    ageController.addListener(notifyListeners);
  }

  var _loading = false;
  var _submitted = false;
  var _personSubmitted = false;
  var _transport = Transport.car;
  var _group = <NewTripPerson>[];
  var _stops = <NewTripStop>[];
  Uint8List? _mapImage;

  /// Trip title field controller.
  final titleController = TextEditingController();

  /// Name field controller, of the person being added.
  final nameController = TextEditingController();

  /// Age field controller, of the person being added.
  final ageController = TextEditingController();

  /// Name field node.
  final nameNode = FocusNode();

  /// Whether the trip is being saved.
  bool get loading => _loading;

  /// Whether the user already tried to save the trip, so what is missing is
  /// shown.
  bool get submitted => _submitted;

  /// The selected transport.
  Transport get transport => _transport;

  /// The people of the trip.
  List<NewTripPerson> get group => List.unmodifiable(_group);

  /// The stops of the trip, in the order of their dates.
  List<NewTripStop> get stops => List.unmodifiable(_stops);

  /// Whether the title is missing, once the user tried to save the trip.
  bool get titleMissing => _submitted && titleController.text.trim().isEmpty;

  /// Whether there are no stops, once the user tried to save the trip.
  bool get stopsMissing => _submitted && _stops.isEmpty;

  /// Whether the group is empty, once the user tried to save the trip.
  bool get groupMissing => _submitted && _group.isEmpty;

  /// Whether the name is missing, once the user tried to add the person.
  bool get nameMissing =>
      _personSubmitted && nameController.text.trim().isEmpty;

  /// Whether the age is missing, once the user tried to add the person.
  bool get ageMissing => _personSubmitted && ageController.text.isEmpty;

  @override
  void dispose() {
    titleController.dispose();
    nameController.dispose();
    ageController.dispose();
    nameNode.dispose();
    super.dispose();
  }

  void _reset() {
    _submitted = false;
    _personSubmitted = false;
    _transport = Transport.car;
    _group = [];
    _stops = [];
    _mapImage = null;
    titleController.clear();
    nameController.clear();
    ageController.clear();
  }

  /// Selects the transport of the trip.
  void selectTransport(Transport value) {
    _transport = value;
    notifyListeners();
  }

  /// Adds the person typed in the fields to the group and clears them. Returns
  /// whether they were valid.
  bool addPerson() {
    _personSubmitted = true;
    final age = int.tryParse(ageController.text);
    if (nameMissing || age == null) {
      notifyListeners();
      return false;
    }

    _group.add(NewTripPerson(name: nameController.text.trim(), age: age));
    _personSubmitted = false;
    nameController.clear();
    ageController.clear();
    return true;
  }

  /// Removes [person] from the group.
  void removePerson(NewTripPerson person) {
    _group.remove(person);
    notifyListeners();
  }

  /// Adds [stop] to the trip, in the place of [replacing] when it is given.
  void saveStop(NewTripStop stop, {NewTripStop? replacing}) {
    _stops
      ..remove(replacing)
      ..add(stop)
      ..sort((a, b) {
        final byStart = a.startDate.compareTo(b.startDate);
        if (byStart != 0) {
          return byStart;
        }

        return a.endDate.compareTo(b.endDate);
      });
    notifyListeners();
  }

  /// Removes [stop] from the trip.
  void removeStop(NewTripStop stop) {
    _stops.remove(stop);
    notifyListeners();
  }

  /// Keeps the picture of the map that is saved with the trip.
  void setMapImage(Uint8List image) {
    _mapImage = image;
  }

  /// Checks whether the trip can be saved, and shows what is missing from now
  /// on.
  bool validate() {
    _submitted = true;
    notifyListeners();
    return !titleMissing && !stopsMissing && !groupMissing;
  }

  /// Saves the trip and clears the form. Returns whether it was
  /// saved; if not, the form is kept.
  Future<bool> register() async {
    _loading = true;
    notifyListeners();

    try {
      await tripUseCase.createTrip(
        NewTrip(
          title: titleController.text.trim(),
          transport: _transport,
          group: _group,
          stops: _stops,
          mapImage: _mapImage,
        ),
      );

      _reset();
      return true;
    } catch (e, stackTrace) {
      logger.e('failed to save trip', error: e, stackTrace: stackTrace);
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
