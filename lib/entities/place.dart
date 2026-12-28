import 'package:latlong2/latlong.dart';

/// Represents a place in the world, such as a city.
final class Place {
  /// Standard constructor.
  const Place({
    required this.name,
    required this.region,
    required this.position,
  });

  /// Name of the place.
  final String name;

  /// Where the place is, such as "Lazio, Italy"; empty when unknown.
  final String region;

  /// Coordinates of the place.
  final LatLng position;
}
