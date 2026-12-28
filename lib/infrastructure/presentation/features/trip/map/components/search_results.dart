import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/place.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';

/// Card with the places found by the search, or why there are none.
class TripMapSearchResults extends StatelessWidget {
  /// Standard constructor.
  const TripMapSearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final state = context.watch<TripMapState>();
    final results = state.results ?? const [];

    return TripMapSurface(
      borderRadius: .circular(24),
      child: switch (state) {
        _ when state.searching => const SizedBox(
          height: 96,
          child: Center(child: CircularProgressIndicator()),
        ),
        _ when state.searchFailed => _Message(intl.searchFailed),
        _ when results.isEmpty => _Message(
          '${intl.noResultsFound}. ${intl.tryDifferentWords}.',
        ),
        _ => ListView.separated(
          shrinkWrap: true,
          padding: const .symmetric(vertical: 4),
          itemCount: results.length,
          separatorBuilder: (_, _) => Divider(
            height: 1,
            indent: 18,
            endIndent: 18,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          itemBuilder: (_, index) => _Result(results[index]),
        ),
      },
    );
  }
}

/// One of the places found.
class _Result extends StatelessWidget {
  const _Result(this.place);

  final Place place;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () => context.read<TripMapState>().selectResult(place),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Padding(
          padding: const .symmetric(horizontal: 18, vertical: 8),
          child: Row(
            spacing: 14,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 22,
                color: colorScheme.onSurfaceVariant,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .start,
                  spacing: 2,
                  children: [
                    Text(place.name, style: textTheme.titleMedium),
                    if (place.region.isNotEmpty)
                      Text(
                        place.region,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Text in the place of the results.
class _Message extends StatelessWidget {
  const _Message(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const .all(18),
        child: Text(
          message,
          textAlign: .center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
