import 'package:flutter/material.dart';

/// Surface of everything shown over the map, with a shadow that separates it
/// from the map.
class TripMapSurface extends StatelessWidget {
  /// Standard constructor.
  const TripMapSurface({
    super.key,
    required this.borderRadius,
    required this.child,
  });

  /// Rounded corners of the surface.
  final BorderRadius borderRadius;

  /// Content of the surface.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: colorScheme.surface,
        borderRadius: borderRadius,
        clipBehavior: .antiAlias,
        child: child,
      ),
    );
  }
}
