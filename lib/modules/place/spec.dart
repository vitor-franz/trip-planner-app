import 'package:latlong2/latlong.dart';
import 'package:trip_planner/entities/place.dart';

/// Defines the interface for finding places and the way between them.
abstract interface class PlaceUseCase {
  /// Searches places by name. The names come in [language], such as "pt".
  ///
  /// The service forbids searching while the user types: call it only when they
  /// ask to search.
  Future<List<Place>> searchPlaces(String query, String language);

  /// Gets the city or region at [position], or null when there is nothing there
  /// (the ocean, for example). The names come in [language], such as "pt".
  Future<Place?> getPlace(LatLng position, String language);

  /// Gets the way by road that goes through [positions], in order.
  Future<List<LatLng>> getRoute(List<LatLng> positions);
}

/// Defines the contract for the services that know the places and the roads.
abstract interface class PlaceRepository {
  /// Searches places by name. The names come in [language], such as "pt".
  Future<List<Place>> searchPlaces(String query, String language);

  /// Gets the city or region at [position], or null when there is nothing there
  /// (the ocean, for example). The names come in [language], such as "pt".
  Future<Place?> getPlace(LatLng position, String language);

  /// Gets the way by road that goes through [positions], in order.
  Future<List<LatLng>> getRoute(List<LatLng> positions);
}
