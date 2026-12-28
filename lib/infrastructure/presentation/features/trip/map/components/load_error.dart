import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';

/// Shown in the place of the map when it can't be loaded.
class TripMapLoadError extends StatelessWidget {
  /// Standard constructor.
  const TripMapLoadError({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: colorScheme.outlineVariant,
      child: Align(
        alignment: const Alignment(0, -0.25),
        child: Padding(
          padding: const .symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: .min,
            spacing: 10,
            children: [
              Icon(
                Icons.wrong_location_outlined,
                size: 44,
                color: colorScheme.onSurfaceVariant,
              ),
              Text(
                intl.mapNotLoaded,
                textAlign: .center,
                style: textTheme.titleLarge,
              ),
              Text(
                intl.mapNotLoadedHint,
                textAlign: .center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              FilledButton(
                onPressed: context.read<TripMapState>().retryMap,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  backgroundColor: colorScheme.secondary,
                  foregroundColor: colorScheme.onSecondary,
                  textStyle: textTheme.labelLarge,
                  shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                ),
                child: Text(intl.tryAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
