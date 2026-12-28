import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/round_button.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';

/// The buttons that move the map, over its attribution.
class TripMapControls extends StatelessWidget {
  /// Standard constructor.
  const TripMapControls({super.key});

  Future<void> _showLocation(BuildContext context) async {
    final intl = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final shown = await context.read<TripMapState>().showLocation();
    if (!context.mounted || shown) {
      return;
    }

    messenger.showSnackBar(SnackBar(content: Text(intl.locationFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final state = context.watch<TripMapState>();
    final stops = context.watch<TripRegisterState>().stops;

    return Column(
      crossAxisAlignment: .end,
      spacing: 10,
      children: [
        if (!state.showingSearch && !state.mapFailed) ...[
          TripMapRoundButton(
            icon: Icons.my_location_rounded,
            tooltip: intl.myLocation,
            loading: state.locating,
            onPressed: () => _showLocation(context),
          ),
          if (stops.isNotEmpty && state.point == null)
            TripMapRoundButton(
              icon: Icons.fullscreen_rounded,
              tooltip: intl.showWholeTrip,
              onPressed: () => state.showStops(stops),
            ),
        ],
        const TripMapAttribution(),
      ],
    );
  }
}

/// Credit of the map, required by OpenStreetMap: it must always be visible and
/// open the page with the license.
class TripMapAttribution extends StatelessWidget {
  /// Standard constructor.
  const TripMapAttribution({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      link: true,
      child: Material(
        color: colorScheme.surface,
        borderRadius: .circular(6),
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: context.read<TripMapState>().openMapLicense,
          child: Padding(
            padding: const .symmetric(horizontal: 8, vertical: 5),
            child: Text(
              '© OpenStreetMap contributors',
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(fontWeight: .w500, decoration: .underline),
            ),
          ),
        ),
      ),
    );
  }
}
