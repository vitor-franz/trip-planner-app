import 'package:trip_planner/entities/settings.dart';

/// Defines the interface for managing settings.
abstract interface class SettingsUseCase {
  /// Saves the language preference.
  Future<void> updateLanguage(Language language);

  /// Gets the saved language preference; null when the user hasn't chosen one.
  Future<Language?> getLanguage();

  /// Saves the theme preference.
  Future<void> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference; [ThemePreference.system] when the user
  /// hasn't chosen one.
  Future<ThemePreference> getTheme();
}

/// Defines the contract for reading and saving the settings on the device.
abstract interface class SettingsRepository {
  /// Saves the language preference.
  Future<void> updateLanguage(Language language);

  /// Gets the saved language preference; null when none is saved or the saved
  /// value isn't supported.
  Future<Language?> getLanguage();

  /// Saves the theme preference.
  Future<void> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference; [ThemePreference.system] when none is
  /// saved or the saved value is unknown.
  Future<ThemePreference> getTheme();
}
