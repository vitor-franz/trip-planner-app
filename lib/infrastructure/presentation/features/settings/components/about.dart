import 'package:flutter/material.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';

/// Version of the app; keep it equal to the one in pubspec.yaml.
const _appVersion = '1.0.0';

/// Information about the app: its version and where the maps come from.
class SettingsAbout extends StatelessWidget {
  /// Standard constructor.
  const SettingsAbout({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);

    return Column(
      children: [
        _AboutRow(label: intl.tripPlanner, value: intl.version(_appVersion)),
        Divider(
          height: 1,
          thickness: 1,
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        _AboutRow(label: intl.maps, value: 'OpenStreetMap contributors'),
      ],
    );
  }
}

/// A piece of information, with its name on the left.
class _AboutRow extends StatelessWidget {
  const _AboutRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Row(
        spacing: 12,
        children: [
          Text(label, style: textTheme.bodyLarge?.copyWith(fontWeight: .w600)),
          Expanded(
            child: Text(
              value,
              textAlign: .end,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
