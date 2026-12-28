import 'package:flutter/material.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';

/// Round button with an icon, shown over the map.
class TripMapRoundButton extends StatelessWidget {
  /// Standard constructor.
  const TripMapRoundButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.loading = false,
  });

  /// Icon of the button.
  final IconData icon;

  /// What the button does.
  final String tooltip;

  /// Called when the button is pressed.
  final VoidCallback onPressed;

  /// When true, the button shows a spinner instead of [icon].
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TripMapSurface(
      borderRadius: .circular(24),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        constraints: const BoxConstraints.tightFor(width: 48, height: 48),
        color: colorScheme.onSurface,
        icon: loading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colorScheme.onSurface,
                ),
              )
            : Icon(icon, size: 22),
      ),
    );
  }
}
