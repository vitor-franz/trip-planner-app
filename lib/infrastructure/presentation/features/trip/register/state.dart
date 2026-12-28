import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:trip_planner/entities/stop.dart';
import 'package:trip_planner/entities/stop_experience.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';
import 'package:trip_planner/infrastructure/presentation/trip/map_screen.dart';
import 'package:trip_planner/logger.dart';

/// Represents the state for the trip register screen: everything of the new
/// trip except its stops, which stay in `TripProvider` until the map screen, which
/// also changes them, is redesigned.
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
  var _mapKey = GlobalKey<MapScreenState>();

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

  /// Key of the map shown on the screen, whose picture is saved with the trip.
  GlobalKey<MapScreenState> get mapKey => _mapKey;

  /// Whether the title is missing, once the user tried to save the trip.
  bool get titleMissing => _submitted && titleController.text.trim().isEmpty;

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

  /// Converts a stop of the map screen, which still keeps the dates as text.
  NewTripStop _toNewTripStop(Stop stop) {
    final dateFormat = DateFormat('d/M/yyyy');

    return NewTripStop(
      location: stop.location,
      startDate: dateFormat.parse(stop.start_date),
      endDate: dateFormat.parse(stop.end_date),
      latitude: stop.latitude,
      longitude: stop.longitude,
      experiences: [
        for (final item in stop.stopExperiences ?? const <StopExperience>[])
          item.experience,
      ],
    );
  }

  void _reset() {
    _submitted = false;
    _personSubmitted = false;
    _transport = Transport.car;
    _group = [];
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

  /// Recreates the map of the screen. It only reads the stops when it opens, so
  /// this is needed after they change somewhere else.
  void reloadMap() {
    _mapKey = GlobalKey<MapScreenState>();
    notifyListeners();
  }

  /// Checks whether the trip can be saved with [stops], and shows what is
  /// missing from now on.
  bool validate(List<Stop> stops) {
    _submitted = true;
    notifyListeners();
    return !titleMissing && !groupMissing && stops.isNotEmpty;
  }

  /// Saves the trip with [stops] and clears the form. Returns whether it was
  /// saved; if not, the form is kept.
  Future<bool> register(List<Stop> stops) async {
    _loading = true;
    notifyListeners();

    try {
      final mapImage = await _mapKey.currentState?.captureMapScreenshot();

      await tripUseCase.createTrip(
        NewTrip(
          title: titleController.text.trim(),
          transport: _transport,
          group: _group,
          stops: stops.map(_toNewTripStop).toList(),
          mapImage: mapImage,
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
