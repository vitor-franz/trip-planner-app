import 'package:flutter/material.dart';
import 'package:trip_planner/logger.dart';
import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';

/// Represents the application state.
class AppState with ChangeNotifier {
  Language? _language;
  var _theme = ThemePreference.system;

  /// The user's preferred language; null follows the device, until the user
  /// chooses one.
  Language? get language => _language;

  /// The user's preferred theme.
  ThemePreference get theme => _theme;

  /// Loads the saved language and theme. Called before the app starts; if it
  /// fails, the app opens with the defaults.
  Future<void> loadSettings() async {
    try {
      _language = await settingsUseCase.getLanguage();
      _theme = await settingsUseCase.getTheme();
    } catch (e, stackTrace) {
      logger.e('failed to load settings', error: e, stackTrace: stackTrace);
    }

    notifyListeners();
  }

  /// Applies [value] right away and saves it. Returns whether it was saved; if
  /// not, the choice still holds until the app restarts.
  Future<bool> setLanguage(Language value) async {
    _language = value;
    notifyListeners();

    try {
      await settingsUseCase.updateLanguage(value);
      return true;
    } catch (e, stackTrace) {
      logger.e('failed to save language', error: e, stackTrace: stackTrace);
      return false;
    }
  }

  /// Applies [value] right away and saves it. Returns whether it was saved; if
  /// not, the choice still holds until the app restarts.
  Future<bool> setTheme(ThemePreference value) async {
    _theme = value;
    notifyListeners();

    try {
      await settingsUseCase.updateTheme(value);
      return true;
    } catch (e, stackTrace) {
      logger.e('failed to save theme', error: e, stackTrace: stackTrace);
      return false;
    }
  }
}
