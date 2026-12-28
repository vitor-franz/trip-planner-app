import 'package:flutter/material.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/modules/trip/spec.dart';

class TripProvider extends ChangeNotifier {
  TripProvider({ required this.tripUseCase });

  final TripUseCase tripUseCase;

  Trip? _trip;
  Trip? get trip => _trip;
  set trip(Trip? newTrip) {
    _trip = newTrip;
    notifyListeners();
  }

  List<Trip> _trips = [];
  List<Trip> get trips => _trips;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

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
}
