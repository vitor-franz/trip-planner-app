import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/app_state.dart';
import 'package:trip_planner/infrastructure/presentation/features/settings/components/about.dart';
import 'package:trip_planner/infrastructure/presentation/features/settings/components/language_options.dart';
import 'package:trip_planner/infrastructure/presentation/features/settings/components/theme_options.dart';

/// Preferences of the app: language, theme and information about it.
class SettingsScreen extends StatelessWidget {
  /// Standard constructor.
  const SettingsScreen({super.key});

  /// Tells the user when the choice being saved in [saving] couldn't be saved.
  Future<void> _warnIfNotSaved(
    BuildContext context,
    Future<bool> saving,
  ) async {
    final saved = await saving;
    if (saved || !context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).settingsNotSaved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final appState = context.watch<AppState>();

    // Until the user chooses one, the language in use is the device's.
    final language =
        appState.language ??
        Language.fromCode(Localizations.localeOf(context).languageCode);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const .fromLTRB(20, 26, 20, 18),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Text(
              intl.preferences,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 28),
            _Section(
              title: intl.language,
              child: SettingsLanguageOptions(
                selected: language,
                onSelected: (value) =>
                    _warnIfNotSaved(context, appState.setLanguage(value)),
              ),
            ),
            const SizedBox(height: 28),
            _Section(
              title: intl.theme,
              child: SettingsThemeOptions(
                selected: appState.theme,
                onSelected: (value) =>
                    _warnIfNotSaved(context, appState.setTheme(value)),
              ),
            ),
            const SizedBox(height: 28),
            _Section(
              title: intl.aboutApp,
              spacing: 4,
              child: const SettingsAbout(),
            ),
          ],
        ),
      ),
    );
  }
}

/// A titled part of the screen.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.spacing = 12});

  final String title;
  final Widget child;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: spacing),
        child,
      ],
    );
  }
}
