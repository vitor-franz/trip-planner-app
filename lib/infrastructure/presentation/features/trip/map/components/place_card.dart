import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_button.dart';

/// Card with the place chosen on the map, to add it to the trip. While nothing
/// is chosen, explains how to choose.
class TripMapPlaceCard extends StatelessWidget {
  /// Standard constructor.
  const TripMapPlaceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final state = context.watch<TripMapState>();
    final place = state.place;

    return TripMapSurface(
      borderRadius: .circular(24),
      child: Padding(
        padding: const .all(18),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          spacing: 14,
          children: [
            if (state.loadingPlace)
              const SizedBox(
                height: 48,
                child: Center(child: CircularProgressIndicator()),
              )
            else
              TripMapPlaceTitle(
                title: place?.name ?? intl.whereTo,
                subtitle: place?.region ?? intl.whereToHint,
              ),
            if (place != null)
              DefaultButton(callback: state.openForm, text: intl.addStop),
          ],
        ),
      ),
    );
  }
}

/// Name of a place over its region.
class TripMapPlaceTitle extends StatelessWidget {
  /// Standard constructor.
  const TripMapPlaceTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  /// Text in evidence.
  final String title;

  /// Text under [title]; hidden when empty.
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: .start,
      spacing: 3,
      children: [
        Text(title, style: textTheme.headlineSmall?.copyWith(fontSize: 23)),
        if (subtitle.isNotEmpty)
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
