import 'package:flutter/material.dart';

/// One of a few options shown side by side, with an icon over its name. Only
/// one of them is selected at a time.
class DefaultOption extends StatelessWidget {
  /// Standard constructor.
  const DefaultOption({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  /// Icon of the option.
  final IconData icon;

  /// Name of the option; it shrinks to stay in one line.
  final String label;

  /// Whether this is the selected option.
  final bool selected;

  /// Called when the user taps the option.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final foreground = selected
        ? colorScheme.onSecondary
        : colorScheme.onSurface;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      child: Material(
        color: selected ? colorScheme.secondary : colorScheme.surfaceContainer,
        borderRadius: .circular(16),
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 78),
            child: Padding(
              padding: const .symmetric(horizontal: 4, vertical: 8),
              child: Column(
                mainAxisAlignment: .center,
                spacing: 7,
                children: [
                  Icon(icon, size: 24, color: foreground),
                  FittedBox(
                    fit: .scaleDown,
                    child: Text(
                      label,
                      style: textTheme.labelMedium?.copyWith(color: foreground),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
