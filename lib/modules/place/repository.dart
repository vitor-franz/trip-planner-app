import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:trip_planner/entities/place.dart';
import 'package:trip_planner/modules/place/spec.dart';

/// Creates the [PlaceRepository] that finds the places on Nominatim and the
/// roads on OSRM, both based on OpenStreetMap.
PlaceRepository newPlaceRepository(http.Client client) {
  return _PlaceRepository(client);
}

class _PlaceRepository implements PlaceRepository {
  _PlaceRepository(this._client);

  final http.Client _client;

  // When the next request to Nominatim can be sent.
  var _nextTurn = DateTime(0);

  static const _userAgent = 'TripPlanner/1.0 (trip_planner_app)';
  static const _timeout = Duration(seconds: 15);

  Future<dynamic> _get(Uri url, {String? language}) async {
    final response = await _client
        .get(
          url,
          headers: {'User-Agent': _userAgent, 'Accept-Language': ?language},
        )
        .timeout(_timeout);
    if (response.statusCode != 200) {
      throw http.ClientException('status ${response.statusCode}', url);
    }

    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  /// Sends a request to Nominatim, which allows only one per second.
  Future<dynamic> _getFromNominatim(
    String path,
    Map<String, String> parameters,
    String language,
  ) async {
    final now = DateTime.now();
    final turn = _nextTurn.isAfter(now) ? _nextTurn : now;
    _nextTurn = turn.add(const Duration(seconds: 1));
    await Future<void>.delayed(turn.difference(now));

    return await _get(
      Uri.https('nominatim.openstreetmap.org', path, {
        ...parameters,
        'format': 'jsonv2',
        'addressdetails': '1',
      }),
      language: language,
    );
  }

  /// Reads a place of Nominatim, or null when it has no name.
  Place? _toPlace(Map<String, dynamic> json, LatLng position) {
    final address = json['address'] as Map<String, dynamic>? ?? const {};
    final names = [
      json['name'],
      address['city'],
      address['town'],
      address['village'],
      address['state'],
      address['country'],
    ].whereType<String>().where((name) => name.isNotEmpty);
    if (names.isEmpty) {
      return null;
    }

    final name = names.first;
    final region = {
      address['state'],
      address['country'],
    }.whereType<String>().where((item) => item != name);

    return Place(name: name, region: region.join(', '), position: position);
  }

  @override
  Future<List<Place>> searchPlaces(String query, String language) async {
    final results = await _getFromNominatim('/search', {
      'q': query,
      'limit': '5',
    }, language) as List<dynamic>;

    return [
      for (final result in results.cast<Map<String, dynamic>>())
        ?_toPlace(
          result,
          LatLng(
            double.parse(result['lat'] as String),
            double.parse(result['lon'] as String),
          ),
        ),
    ];
  }

  @override
  Future<Place?> getPlace(LatLng position, String language) async {
    final result = await _getFromNominatim('/reverse', {
      'lat': '${position.latitude}',
      'lon': '${position.longitude}',
      // The level of a city; closer, it would give the street.
      'zoom': '10',
    }, language) as Map<String, dynamic>;

    return _toPlace(result, position);
  }

  @override
  Future<List<LatLng>> getRoute(List<LatLng> positions) async {
    final coordinates = positions
        .map((position) => '${position.longitude},${position.latitude}')
        .join(';');
    final result = await _get(
      Uri.https('router.project-osrm.org', '/route/v1/driving/$coordinates', {
        'overview': 'full',
        'geometries': 'geojson',
      }),
    ) as Map<String, dynamic>;

    final route = (result['routes'] as List<dynamic>).first as Map;
    final points = (route['geometry'] as Map)['coordinates'] as List<dynamic>;

    return [
      for (final point in points.cast<List<dynamic>>())
        LatLng((point[1] as num).toDouble(), (point[0] as num).toDouble()),
    ];
  }
}
