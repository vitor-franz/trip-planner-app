import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/features/settings/screen.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/screen.dart';
import 'package:trip_planner/infrastructure/presentation/home/home_screen.dart';
import 'package:trip_planner/infrastructure/presentation/shared/layout/navigation_bar.dart';
import 'package:trip_planner/infrastructure/presentation/shared/layout/shell_state.dart';
import 'package:trip_planner/infrastructure/presentation/trip/list_trips_screen.dart';

/// Frame of the app's main sections: shows the current section with the
/// bottom navigation under it.
class AppShell extends StatelessWidget {
  /// Standard constructor.
  const AppShell({super.key});

  /// The sections, in the order of the bottom navigation.
  static const _sections = [
    HomeScreen(),
    TripRegisterScreen(),
    ListTripsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShellState>();

    return Scaffold(
      body: _sections[state.index],
      bottomNavigationBar: ShellNavigationBar(
        currentIndex: state.index,
        onSelected: (index) => state.index = index,
      ),
    );
  }
}
