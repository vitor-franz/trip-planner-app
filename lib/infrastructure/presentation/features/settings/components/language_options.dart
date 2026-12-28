import 'package:flutter/material.dart';
import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';

/// List of the app's languages, with the one in use marked.
class SettingsLanguageOptions extends StatelessWidget {
  /// Standard constructor.
  const SettingsLanguageOptions({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  /// The language in use.
  final Language? selected;

  /// Called with the language the user tapped.
  final ValueChanged<Language> onSelected;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainer,
      borderRadius: .circular(24),
      clipBehavior: .antiAlias,
      child: Padding(
        padding: const .symmetric(vertical: 4),
        child: Column(
          children: [
            for (final language in Language.values) ...[
              if (language != Language.values.first)
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 18,
                  endIndent: 18,
                  color: colorScheme.surfaceContainerHighest,
                ),
              _LanguageOption(
                label: switch (language) {
                  .portuguese => intl.portuguese,
                  .english => intl.english,
                  .spanish => intl.spanish,
                },
                selected: language == selected,
                onTap: () => onSelected(language),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// One language of the list.
class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 62),
          child: Padding(
            padding: const .symmetric(horizontal: 18, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: textTheme.titleMedium?.copyWith(fontWeight: .w600),
                  ),
                ),
                const SizedBox(width: 12),
                _Mark(selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Circle that shows whether an option is the selected one.
class _Mark extends StatelessWidget {
  const _Mark({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: .circle,
        color: colorScheme.surface,
        border: selected
            ? .all(color: colorScheme.primary, width: 7)
            : .all(color: colorScheme.onSurfaceVariant, width: 1.5),
      ),
    );
  }
}
