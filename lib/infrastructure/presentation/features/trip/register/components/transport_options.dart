import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_option.dart';

/// The transports side by side, with the one of the trip selected.
class TripRegisterTransportOptions extends StatelessWidget {
  /// Standard constructor.
  const TripRegisterTransportOptions({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final state = context.watch<TripRegisterState>();

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(intl.transport, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 10),
        Row(
          spacing: 8,
          children: [
            for (final transport in Transport.values)
              Expanded(
                child: DefaultOption(
                  icon: switch (transport) {
                    .car => Icons.directions_car_outlined,
                    .motorcycle => Icons.two_wheeler_rounded,
                    .bus => Icons.directions_bus_outlined,
                    .airplane => Icons.flight_rounded,
                    .ship => Icons.directions_boat_outlined,
                  },
                  label: switch (transport) {
                    .car => intl.car,
                    .motorcycle => intl.motorcycle,
                    .bus => intl.bus,
                    .airplane => intl.airplane,
                    .ship => intl.ship,
                  },
                  selected: transport == state.transport,
                  onTap: () => state.selectTransport(transport),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
