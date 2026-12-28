import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:trip_planner/entities/stop.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/modules/stop/stop_usecase.dart';
import 'package:trip_planner/modules/trip/spec.dart';

class TripProvider extends ChangeNotifier {
  TripProvider({ required this.tripUseCase, required this.stopUseCase });

  final TripUseCase tripUseCase;
  final StopUseCase stopUseCase;

  Trip? _trip;
  Trip? get trip => _trip;
  set trip(Trip? newTrip) {
    _trip = newTrip;
    notifyListeners();
  }

  List<Trip> _trips = [];
  List<Trip> get trips => _trips;

  List<Stop> _stops = [];
  List<Stop> get stops => _stops;
  set stops(List<Stop> newStops) {
    _stops = newStops;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorStartDate;
  String? _errorEndDate;

  String? get errorStartDate => _errorStartDate;
  String? get errorEndDate => _errorEndDate;

  bool validateStopDates(String startDate, String endDate, BuildContext context) {
    _errorStartDate = stopUseCase.validateStartDate(startDate, context);
    _errorEndDate = stopUseCase.validateEndDate(endDate, context);

    if(_errorStartDate == null && _errorEndDate == null) {
      _errorStartDate = stopUseCase.validateDates(startDate, endDate, context);
      _errorEndDate = stopUseCase.validateDates(startDate, endDate, context);
    }

    notifyListeners();

    return _errorStartDate == null && _errorEndDate == null;
  }

  Future<String?> deleteTrip(int? id, BuildContext context) async {
    final intl = AppLocalizations.of(context);
    _isLoading = true;
    notifyListeners();

    try {
      final result = await tripUseCase.deleteTrip(id!);

      if(result > 0) return null;
      return intl.error;
    } catch(e) {
      return intl.unexpectedError;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> updateTrip(Trip trip, BuildContext context) async {
    final intl = AppLocalizations.of(context);
    _isLoading = true;
    notifyListeners();

    try {
      final result = await tripUseCase.updateTrip(trip);

      if(result > 0) return null;
      return intl.error;
    } catch(e) {
      return intl.unexpectedError;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getAllTrips() async {
    _isLoading = true;
    notifyListeners();

    try {
      _trips = await tripUseCase.getAllTrips();
    } catch(e) {
      _trips = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addStop(Stop stop) {
    _stops.add(stop);
    notifyListeners();
  }

  void deleteStop(int index) {
    _stops.removeAt(index);
    notifyListeners();
  }

  void updateStop(int index, Stop stop) {
    _stops[index] = stop;
    notifyListeners();
  }

  Future<String?> getAddressFromCoordinates(LatLng position) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Returns address
      return await stopUseCase.getAddressFromCoordinates(position);
    } catch(e) {
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<LatLng>> getRoute(List<LatLng> points) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Returns route
      return stopUseCase.getRoute(points);
    } catch(e) {
      return [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    
  }
}