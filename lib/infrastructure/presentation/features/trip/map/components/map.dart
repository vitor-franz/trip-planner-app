import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/theme.dart';

/// The map with the numbered stops and the line that connects them.
///
/// What is drawn on it always has the colors of the light theme, because the map
/// is light in both.
class TripMapView extends StatelessWidget {
  /// Standard constructor.
  const TripMapView({super.key});

  // A wide view of the world, for a trip without stops.
  static const _initialCenter = LatLng(15, -20);
  static const _initialZoom = 2.0;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final colorScheme = lightTheme.colorScheme;
    final state = context.watch<TripMapState>();
    final registerState = context.watch<TripRegisterState>();
    final stops = registerState.stops;
    final route = state.route;

    return RepaintBoundary(
      key: state.mapKey,
      child: FlutterMap(
        mapController: state.mapController,
        options: MapOptions(
          initialCenter: _initialCenter,
          initialZoom: _initialZoom,
          initialCameraFit: stops.isEmpty ? null : TripMapState.fitStops(stops),
          minZoom: 0,
          maxZoom: 19,
          backgroundColor: colorScheme.outlineVariant,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
          ),
          onTap: (_, position) {
            FocusScope.of(context).unfocus();
            state.selectPoint(position, language, intl.unknownPlace);
          },
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'trip_planner_app',
            evictErrorTileStrategy: .dispose,
            reset: state.tilesReset,
            errorTileCallback: (_, _, _) => state.onTileError(),
            tileBuilder: (_, child, tile) {
              state.onTileBuilt(tile);
              return child;
            },
          ),
          if (route.length > 1)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: route,
                  strokeWidth: 8,
                  color: colorScheme.surface,
                ),
                Polyline(
                  points: route,
                  strokeWidth: 4,
                  color: colorScheme.onSurface,
                  pattern: registerState.transport.usesRoads
                      ? const .solid()
                      : const .dotted(spacingFactor: 2),
                ),
              ],
            ),
          if (state.located && !state.takingPicture)
            const CurrentLocationLayer(),
          MarkerLayer(
            markers: [
              for (final (index, stop) in stops.indexed)
                if (!state.formOpen || stop != state.editedStop)
                  Marker(
                    point: stop.place.position,
                    width: 48,
                    height: 48,
                    child: GestureDetector(
                      behavior: .opaque,
                      onTap: () => state.selectStop(stop),
                      child: _Pin(
                        highlighted:
                            state.point == null &&
                            !state.takingPicture &&
                            stop == state.selectedStop,
                        number: index + 1,
                        semanticLabel: stop.place.name,
                      ),
                    ),
                  ),
              if (state.point case final point? when !state.takingPicture)
                Marker(
                  point: point,
                  width: 48,
                  height: 48,
                  child: _Pin(
                    highlighted: true,
                    number: switch (state.editedStop) {
                      final stop? when state.formOpen =>
                        stops.indexOf(stop) + 1,
                      _ => null,
                    },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Mark of a stop on the map, with its [number], or with a plus for a new one.
class _Pin extends StatelessWidget {
  const _Pin({
    required this.highlighted,
    required this.number,
    this.semanticLabel,
  });

  final bool highlighted;
  final int? number;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = lightTheme.colorScheme;
    final size = highlighted ? 44.0 : 30.0;

    return Semantics(
      label: semanticLabel,
      child: Center(
        child: Container(
          width: size,
          height: size,
          alignment: .center,
          decoration: BoxDecoration(
            shape: .circle,
            color: highlighted ? colorScheme.primary : colorScheme.secondary,
            border: .all(color: colorScheme.surface, width: 3),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(alpha: 0.2),
                blurRadius: 12,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: switch (number) {
            final number? => Text(
              '$number',
              // The pin doesn't grow with the font.
              textScaler: .noScaling,
              style: TextStyle(
                fontSize: highlighted ? 20 : 15,
                fontWeight: .w800,
                height: 1,
                color: colorScheme.onSecondary,
              ),
            ),
            null => Icon(
              Icons.add_rounded,
              size: 24,
              color: colorScheme.onPrimary,
            ),
          },
        ),
      ),
    );
  }
}
