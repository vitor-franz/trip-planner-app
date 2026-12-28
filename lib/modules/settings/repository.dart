import 'package:shared_preferences/shared_preferences.dart';
import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/modules/settings/spec.dart';

/// Creates the [SettingsRepository] that keeps the settings in [preferences].
SettingsRepository newSettingsRepository(SharedPreferencesAsync preferences) {
  return _SettingsRepository(preferences);
}

class _SettingsRepository implements SettingsRepository {
  const _SettingsRepository(this._preferences);

  final SharedPreferencesAsync _preferences;

  static const _languageKey = 'app_language';
  static const _themeKey = 'app_theme';

  @override
  Future<Language?> getLanguage() async {
    final code = await _preferences.getString(_languageKey);
    if (code == null) {
      return null;
    }

    return Language.fromCode(code);
  }

  @override
  Future<void> updateLanguage(Language language) async {
    await _preferences.setString(_languageKey, language.code);
  }

  @override
  Future<ThemePreference> getTheme() async {
    final theme = await _preferences.getString(_themeKey);
    return ThemePreference.values.asNameMap()[theme] ?? .system;
  }

  @override
  Future<void> updateTheme(ThemePreference theme) async {
    await _preferences.setString(_themeKey, theme.name);
  }
}
