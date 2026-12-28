import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/trip/map_screen.dart';
import 'package:trip_planner/infrastructure/presentation/trip/trip_state.dart';

/// The map in full screen, where stops are added by tapping it. When the user
/// leaves, takes the picture of the map that is saved with the trip.
class TripRegisterMap extends StatefulWidget {
  /// Standard constructor.
  const TripRegisterMap({super.key});

  @override
  State<TripRegisterMap> createState() => _TripRegisterMapState();
}

class _TripRegisterMapState extends State<TripRegisterMap> {
  final _mapKey = GlobalKey<MapScreenState>();
  var _leaving = false;

  Future<void> _leave() async {
    if (_leaving) {
      return;
    }

    _leaving = true;
    await context.read<TripRegisterState>().takeMapPicture(_mapKey);
    if (!mounted) {
      return;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final hasStops = context.watch<TripProvider>().stops.isNotEmpty;

    return PopScope(
      // The picture can only be taken while the map is on the screen.
      canPop: !hasStops,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _leave();
        }
      },
      child: MapScreen(key: _mapKey),
    );
  }
}
