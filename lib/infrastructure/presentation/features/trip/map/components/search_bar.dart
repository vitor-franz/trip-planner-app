import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/round_button.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';

/// Top of the map: the button to go back and the search of places.
class TripMapSearchBar extends StatelessWidget {
  /// Standard constructor.
  const TripMapSearchBar({super.key, required this.onBack});

  /// Called when the user goes back.
  final VoidCallback onBack;

  void _search(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<TripMapState>().search(
      Localizations.localeOf(context).languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final state = context.watch<TripMapState>();

    return Row(
      spacing: 10,
      children: [
        TripMapRoundButton(
          icon: Icons.arrow_back_ios_new_rounded,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: onBack,
        ),
        Expanded(
          child: TripMapSurface(
            borderRadius: .circular(24),
            child: Padding(
              padding: const .fromLTRB(16, 2, 2, 2),
              child: Row(
                spacing: 10,
                children: [
                  const Icon(Icons.search_rounded, size: 20),
                  Expanded(
                    child: TextField(
                      controller: state.searchController,
                      textInputAction: .search,
                      textCapitalization: .words,
                      onSubmitted: (_) => _search(context),
                      style: textTheme.bodyLarge,
                      decoration: InputDecoration.collapsed(
                        hintText: intl.searchPlace,
                        hintStyle: textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  FilledButton(
                    onPressed: () => _search(context),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      tapTargetSize: .shrinkWrap,
                      padding: const .symmetric(horizontal: 16),
                      backgroundColor: colorScheme.secondary,
                      foregroundColor: colorScheme.onSecondary,
                      textStyle: textTheme.titleSmall?.copyWith(
                        fontWeight: .w700,
                      ),
                    ),
                    child: Text(intl.search),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
