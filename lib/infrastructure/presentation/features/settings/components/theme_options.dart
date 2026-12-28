import 'package:flutter/material.dart';
import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_option.dart';

/// The app's themes side by side, with an explanation of the selected one.
class SettingsThemeOptions extends StatelessWidget {
  /// Standard constructor.
  const SettingsThemeOptions({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  /// The theme in use.
  final ThemePreference selected;

  /// Called with the theme the user tapped.
  final ValueChanged<ThemePreference> onSelected;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          spacing: 8,
          children: [
            for (final theme in ThemePreference.values)
              Expanded(
                child: DefaultOption(
                  icon: switch (theme) {
                    .system => Icons.smartphone_rounded,
                    .light => Icons.light_mode_outlined,
                    .dark => Icons.dark_mode_outlined,
                  },
                  label: switch (theme) {
                    .system => intl.themeSystem,
                    .light => intl.themeLight,
                    .dark => intl.themeDark,
                  },
                  selected: theme == selected,
                  onTap: () => onSelected(theme),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Semantics(
          liveRegion: true,
          child: Text(
            switch (selected) {
              .system => intl.themeSystemHint,
              .light => intl.themeLightHint,
              .dark => intl.themeDarkHint,
            },
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}
