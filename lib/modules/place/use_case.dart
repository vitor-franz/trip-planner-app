import 'package:latlong2/latlong.dart';
import 'package:trip_planner/entities/place.dart';
import 'package:trip_planner/modules/place/spec.dart';

/// Creates the [PlaceUseCase] backed by [repository].
PlaceUseCase newPlaceUseCase(PlaceRepository repository) {
  return _PlaceUseCase(repository);
}

class _PlaceUseCase implements PlaceUseCase {
  const _PlaceUseCase(this._repository);

  final PlaceRepository _repository;

  @override
  Future<List<Place>> searchPlaces(String query, String language) async {
    return await _repository.searchPlaces(query, language);
  }

  @override
  Future<Place?> getPlace(LatLng position, String language) async {
    return await _repository.getPlace(position, language);
  }

  @override
  Future<List<LatLng>> getRoute(List<LatLng> positions) async {
    return await _repository.getRoute(positions);
  }
}
