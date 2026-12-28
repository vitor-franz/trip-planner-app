import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/stop.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_error_text.dart';
import 'package:trip_planner/infrastructure/presentation/shared/utils/date_range.dart';
import 'package:trip_planner/infrastructure/presentation/trip/map_screen.dart';
import 'package:trip_planner/infrastructure/presentation/trip/trip_state.dart';

/// The stops of the new trip, on a map and as a list. Stops are added by
/// tapping the map.
class TripRegisterStops extends StatelessWidget {
  /// Standard constructor.
  const TripRegisterStops({super.key});

  Future<void> _openMap(BuildContext context) async {
    final state = context.read<TripRegisterState>();

    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const MapScreen()),
    );

    state.reloadMap();
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final state = context.watch<TripRegisterState>();
    final tripProvider = context.watch<TripProvider>();
    final stops = tripProvider.stops;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(intl.tripStops, style: textTheme.titleLarge)),
            TextButton(
              onPressed: () => _openMap(context),
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 44),
                padding: .zero,
                foregroundColor: colorScheme.onSurface,
                textStyle: textTheme.titleSmall?.copyWith(
                  decoration: .underline,
                ),
              ),
              child: Text(intl.viewMap),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: .circular(20),
          child: SizedBox(height: 220, child: MapScreen(key: state.mapKey)),
        ),
        for (final (index, stop) in stops.indexed) ...[
          const SizedBox(height: 14),
          _StopRow(
            stop: stop,
            onDelete: () {
              tripProvider.deleteStop(index);
              state.reloadMap();
            },
          ),
        ],
        if (state.submitted && stops.isEmpty) ...[
          const SizedBox(height: 14),
          DefaultErrorText(intl.stopsEmpty),
        ],
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: () => _openMap(context),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            foregroundColor: colorScheme.onSurface,
            side: BorderSide(color: colorScheme.onSurface, width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: .circular(16)),
            textStyle: textTheme.labelLarge,
          ),
          icon: const Icon(Icons.add_rounded, size: 20),
          label: Text(intl.addStop),
        ),
      ],
    );
  }
}

/// A stop of the list, with its place and dates.
class _StopRow extends StatelessWidget {
  const _StopRow({required this.stop, required this.onDelete});

  final Stop stop;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainer,
            borderRadius: .circular(16),
          ),
          child: Icon(
            Icons.location_on_outlined,
            size: 26,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            spacing: 2,
            children: [
              Text(stop.location, style: textTheme.titleMedium),
              Text(
                formatDateRange(
                  stop.start_date,
                  stop.end_date,
                  Localizations.localeOf(context).languageCode,
                ),
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onDelete,
          tooltip: intl.deleteItem(stop.location),
          color: colorScheme.onSurfaceVariant,
          icon: const Icon(Icons.close_rounded, size: 20),
        ),
      ],
    );
  }
}
