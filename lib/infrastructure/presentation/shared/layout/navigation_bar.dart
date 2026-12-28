import 'package:flutter/material.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';

/// Bottom navigation between the app's main sections: home, new trip, trips and
/// preferences, in this order.
class ShellNavigationBar extends StatelessWidget {
  /// Standard constructor.
  const ShellNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  /// Index of the section being shown.
  final int currentIndex;

  /// Called with the index of the section the user tapped.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      // In front, because the bar paints its own background over it.
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onSelected,
        height: 68,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return textTheme.labelSmall?.copyWith(color: colorScheme.onSurface);
          }
          return textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          );
        }),
        destinations: [
          _Destination(icon: Icons.home_outlined, label: intl.navHome),
          _Destination(icon: Icons.add_rounded, label: intl.newTrip),
          _Destination(icon: Icons.route_outlined, label: intl.yourTrips),
          _Destination(icon: Icons.tune_rounded, label: intl.preferences),
        ],
      ),
    );
  }
}

/// One section of the bar; its icon takes the accent color when selected.
class _Destination extends StatelessWidget {
  const _Destination({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return NavigationDestination(
      icon: Icon(icon, size: 24, color: colorScheme.onSurfaceVariant),
      selectedIcon: Icon(icon, size: 24, color: colorScheme.primary),
      label: label,
    );
  }
}
