import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:trip_planner/entities/place.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';
import 'package:trip_planner/logger.dart';
import 'package:url_launcher/url_launcher.dart';

/// Represents the state for the trip map screen: the map, the search and the
/// form of a stop. The stops themselves are in `TripRegisterState`.
class TripMapState with ChangeNotifier {
  var _disposed = false;
  var _searching = false;
  var _searchFailed = false;
  List<Place>? _results;
  var _loadingPlace = false;
  LatLng? _point;
  Place? _place;
  var _formOpen = false;
  var _formSubmitted = false;
  NewTripStop? _editedStop;
  DateTime? _startDate;
  DateTime? _endDate;
  var _experiences = <Experience>{};
  NewTripStop? _selectedStop;
  var _route = <LatLng>[];
  var _locating = false;
  var _located = false;
  var _tileLoaded = false;
  var _mapFailed = false;
  var _takingPicture = false;

  // Identify the last request of each kind, so an older one that takes longer
  // is ignored.
  var _placeRequest = 0;
  var _routeRequest = 0;

  final _pictureTiles = <TileImage>{};
  final _tilesReset = StreamController<void>.broadcast();

  /// Search field controller.
  final searchController = TextEditingController();

  /// Controls the visible area of the map.
  final mapController = MapController();

  /// Key of the map's `RepaintBoundary`, to take its picture.
  final mapKey = GlobalKey();

  /// Whether a search is running.
  bool get searching => _searching;

  /// Whether the last search failed.
  bool get searchFailed => _searchFailed;

  /// The places found by the search, or null when there is no search.
  List<Place>? get results => _results;

  /// Whether something about the search is being shown.
  bool get showingSearch => _searching || _searchFailed || _results != null;

  /// Whether the place of [point] is being found.
  bool get loadingPlace => _loadingPlace;

  /// The point chosen for a new stop.
  LatLng? get point => _point;

  /// The place at [point], once it is found.
  Place? get place => _place;

  /// Whether the form of a stop is open, for [place].
  bool get formOpen => _formOpen;

  /// The stop being edited, or null when it is a new one.
  NewTripStop? get editedStop => _editedStop;

  /// The day of arrival in the form.
  DateTime? get startDate => _startDate;

  /// The day of departure in the form.
  DateTime? get endDate => _endDate;

  /// The experiences selected in the form.
  Set<Experience> get experiences => Set.unmodifiable(_experiences);

  /// Whether the day of arrival is missing, once the user tried to save.
  bool get startDateMissing => _formSubmitted && _startDate == null;

  /// Whether the day of departure is missing, once the user tried to save.
  bool get endDateMissing => _formSubmitted && _endDate == null;

  /// The highlighted stop.
  NewTripStop? get selectedStop => _selectedStop;

  /// The line that connects the stops.
  List<LatLng> get route => _route;

  /// Whether the location of the user is being found.
  bool get locating => _locating;

  /// Whether the location of the user can be shown on the map.
  bool get located => _located;

  /// Whether the map could not be loaded.
  bool get mapFailed => _mapFailed;

  /// Whether the picture of the map is being taken.
  bool get takingPicture => _takingPicture;

  /// Tells the map to load its images again.
  Stream<void> get tilesReset => _tilesReset.stream;

  @override
  void dispose() {
    _disposed = true;
    _tilesReset.close();
    searchController.dispose();
    mapController.dispose();
    super.dispose();
  }

  @override
  void notifyListeners() {
    // The user can leave the screen before a request ends.
    if (_disposed) {
      return;
    }

    super.notifyListeners();
  }

  void _closeSearch() {
    _results = null;
    _searchFailed = false;
  }

  void _clearPoint() {
    _placeRequest++;
    _loadingPlace = false;
    _point = null;
    _place = null;
  }

  /// Keeps only the center of [image], in landscape as the booklet shows it. The
  /// whole screen would also be too big: Android can't read back a database row
  /// with more than 2 MB.
  Future<Uint8List> _crop(ui.Image image) async {
    final imageSize = Size(image.width.toDouble(), image.height.toDouble());

    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(
      image,
      Alignment.center.inscribe(
        applyBoxFit(.cover, imageSize, _pictureSize).source,
        Offset.zero & imageSize,
      ),
      Offset.zero & _pictureSize,
      Paint()..filterQuality = .medium,
    );
    final cropped = await recorder.endRecording().toImage(
      _pictureSize.width.toInt(),
      _pictureSize.height.toInt(),
    );
    final bytes = await cropped.toByteData(format: .png);

    return bytes!.buffer.asUint8List();
  }

  static const _pictureSize = Size(700, 440);

  // How close the map gets when it shows only one stop.
  static const _maxFitZoom = 11.0;

  /// Area with all [stops], and the [route] between them, free of what is shown
  /// over the map.
  static CameraFit fitStops(
    List<NewTripStop> stops, {
    List<LatLng> route = const [],
  }) {
    return CameraFit.coordinates(
      coordinates: [for (final stop in stops) stop.place.position, ...route],
      padding: const .fromLTRB(48, 130, 48, 290),
      maxZoom: _maxFitZoom,
    );
  }

  /// Shows all [stops] on the map.
  void showStops(List<NewTripStop> stops) {
    mapController.fitCamera(fitStops(stops, route: _route));
  }

  /// Searches the typed place. The names come in [language].
  Future<void> search(String language) async {
    final query = searchController.text.trim();
    if (query.isEmpty || _searching) {
      return;
    }

    _closeSearch();
    _clearPoint();
    _searching = true;
    notifyListeners();

    try {
      _results = await placeUseCase.searchPlaces(query, language);
    } catch (e, stackTrace) {
      logger.e('failed to search places', error: e, stackTrace: stackTrace);
      _searchFailed = true;
    } finally {
      _searching = false;
      notifyListeners();
    }
  }

  /// Selects a place found by the search and shows it on the map.
  void selectResult(Place result) {
    _closeSearch();
    _clearPoint();
    searchController.clear();
    _point = result.position;
    _place = result;
    mapController.move(result.position, _maxFitZoom);
    notifyListeners();
  }

  /// Selects a point of the map and finds which place it is, with its name in
  /// [language]. If it can't be found, the place is called [unknownName].
  Future<void> selectPoint(
    LatLng position,
    String language,
    String unknownName,
  ) async {
    if (_formOpen || _searching || _takingPicture) {
      return;
    }

    _closeSearch();
    _clearPoint();
    final request = _placeRequest;
    _point = position;
    _loadingPlace = true;
    // Away from the card at the bottom, which could cover it.
    mapController.move(position, mapController.camera.zoom);
    notifyListeners();

    Place? found;
    try {
      found = await placeUseCase.getPlace(position, language);
    } catch (e, stackTrace) {
      logger.e('failed to get place', error: e, stackTrace: stackTrace);
    }

    if (request != _placeRequest) {
      return;
    }

    _place = found ?? Place(name: unknownName, region: '', position: position);
    _loadingPlace = false;
    notifyListeners();
  }

  /// Highlights [stop] and shows it on the map.
  void selectStop(NewTripStop stop) {
    if (_formOpen || _takingPicture) {
      return;
    }

    _closeSearch();
    _clearPoint();
    _selectedStop = stop;
    mapController.move(stop.place.position, mapController.camera.zoom);
    notifyListeners();
  }

  /// Opens the form to add the selected [place], or to edit [stop].
  void openForm({NewTripStop? stop}) {
    if (stop != null) {
      _closeSearch();
      _clearPoint();
      _place = stop.place;
      _point = stop.place.position;
      _selectedStop = stop;
    }

    _editedStop = stop;
    _startDate = stop?.startDate;
    _endDate = stop?.endDate;
    _experiences = {...?stop?.experiences};
    _formSubmitted = false;
    _formOpen = true;

    // The form covers the bottom of the map.
    final camera = mapController.camera;
    mapController.move(
      _point!,
      camera.zoom,
      offset: Offset(0, -camera.nonRotatedSize.height * 0.32),
    );
    notifyListeners();
  }

  /// Changes the day of arrival; a day of departure before it is cleared.
  void selectStartDate(DateTime date) {
    _startDate = date;
    if (_endDate?.isBefore(date) ?? false) {
      _endDate = null;
    }

    notifyListeners();
  }

  /// Changes the day of departure.
  void selectEndDate(DateTime date) {
    _endDate = date;
    notifyListeners();
  }

  /// Selects [experience], or unselects it.
  void toggleExperience(Experience experience) {
    if (!_experiences.remove(experience)) {
      _experiences.add(experience);
    }

    notifyListeners();
  }

  /// Which of [stops] has dates that overlap the ones of the form, if any.
  NewTripStop? findOverlappingStop(List<NewTripStop> stops) {
    final startDate = _startDate;
    final endDate = _endDate;
    if (startDate == null || endDate == null) {
      return null;
    }

    return tripUseCase.findOverlappingStop(
      stops.where((stop) => stop != _editedStop),
      startDate,
      endDate,
    );
  }

  /// Creates the stop of the form and closes it. Returns null, and shows what is
  /// wrong, if it can't be added to [stops].
  NewTripStop? submitForm(List<NewTripStop> stops) {
    _formSubmitted = true;
    if (startDateMissing ||
        endDateMissing ||
        findOverlappingStop(stops) != null) {
      notifyListeners();
      return null;
    }

    final stop = NewTripStop(
      place: _place!,
      startDate: _startDate!,
      endDate: _endDate!,
      experiences: _experiences,
    );
    _formOpen = false;
    _clearPoint();
    _selectedStop = stop;
    notifyListeners();

    return stop;
  }

  /// Closes what is open over the map. Returns false when there was nothing to
  /// close.
  bool goBack() {
    if (_formOpen) {
      _formOpen = false;
      // A stop being edited has no card of a new place to go back to.
      if (_editedStop != null) {
        _clearPoint();
      }
    } else if (showingSearch) {
      _closeSearch();
    } else if (_point != null) {
      _clearPoint();
    } else {
      return false;
    }

    notifyListeners();
    return true;
  }

  /// Finds the line that connects [stops]: by the roads, or straight for the
  /// transports that don't use them and when the roads can't be found.
  Future<void> loadRoute(List<NewTripStop> stops, Transport transport) async {
    final request = ++_routeRequest;
    final positions = [for (final stop in stops) stop.place.position];
    _route = positions;
    notifyListeners();

    if (positions.length < 2 || !transport.usesRoads) {
      return;
    }

    try {
      final route = await placeUseCase.getRoute(positions);
      if (request != _routeRequest) {
        return;
      }

      _route = route;
      notifyListeners();
    } catch (e, stackTrace) {
      logger.e('failed to get route', error: e, stackTrace: stackTrace);
    }
  }

  /// Shows where the user is, asking for the permission if needed. Returns
  /// whether it worked.
  Future<bool> showLocation() async {
    if (_locating) {
      return true;
    }

    _locating = true;
    notifyListeners();

    try {
      var permission = await Geolocator.checkPermission();
      if (permission == .denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == .denied || permission == .deniedForever) {
        return false;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 20),
        ),
      );
      if (_disposed) {
        return true;
      }

      _located = true;
      mapController.move(
        LatLng(position.latitude, position.longitude),
        _maxFitZoom,
      );
      return true;
    } catch (e, stackTrace) {
      logger.e('failed to get location', error: e, stackTrace: stackTrace);
      return false;
    } finally {
      _locating = false;
      notifyListeners();
    }
  }

  /// Follows the images of the map: must be called when [tile] is drawn.
  void onTileBuilt(TileImage tile) {
    if (tile.loadFinishedAt != null && !tile.loadError) {
      _tileLoaded = true;
    }

    if (_takingPicture) {
      _pictureTiles.add(tile);
    }
  }

  /// Must be called when an image of the map can't be loaded. With no image at
  /// all, the map is considered not loaded.
  void onTileError() {
    if (_tileLoaded || _mapFailed) {
      return;
    }

    _mapFailed = true;
    notifyListeners();
  }

  /// Tries to load the map again.
  void retryMap() {
    _mapFailed = false;
    _tilesReset.add(null);
    notifyListeners();
  }

  /// Opens the page with the license of the map.
  Future<void> openMapLicense() async {
    try {
      await launchUrl(
        Uri.https('www.openstreetmap.org', '/copyright'),
        mode: .externalApplication,
      );
    } catch (e, stackTrace) {
      logger.e('failed to open map license', error: e, stackTrace: stackTrace);
    }
  }

  /// Takes the picture that is saved with the trip, with all [stops]. Returns
  /// null if it fails.
  Future<Uint8List?> takePicture(List<NewTripStop> stops) async {
    final binding = WidgetsBinding.instance;

    try {
      // The picture is a landscape band at the center of the screen.
      final size = mapController.camera.nonRotatedSize;
      final band = size.width * _pictureSize.height / _pictureSize.width;
      final margin = (size.height - band) / 2;
      mapController.fitCamera(
        CameraFit.coordinates(
          coordinates: [
            for (final stop in stops) stop.place.position,
            ..._route,
          ],
          padding: .symmetric(
            horizontal: 32,
            vertical: (margin > 0 ? margin : 0) + 32,
          ),
          maxZoom: _maxFitZoom,
        ),
      );
      await binding.endOfFrame;

      // Draws the map again, now without what isn't of the trip and following
      // the images of the new area.
      _pictureTiles.clear();
      _takingPicture = true;
      notifyListeners();
      await binding.endOfFrame;

      final stopwatch = Stopwatch()..start();
      while (!_mapFailed &&
          stopwatch.elapsed < const Duration(seconds: 4) &&
          _pictureTiles.any((tile) => tile.loadFinishedAt == null)) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }

      // The images appear with a fade.
      await Future<void>.delayed(const Duration(milliseconds: 200));
      await binding.endOfFrame;

      final boundary =
          mapKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      return await _crop(await boundary.toImage(pixelRatio: 2));
    } catch (e, stackTrace) {
      logger.e('failed to take map picture', error: e, stackTrace: stackTrace);
      return null;
    } finally {
      _takingPicture = false;
      _pictureTiles.clear();
      notifyListeners();
    }
  }
}
