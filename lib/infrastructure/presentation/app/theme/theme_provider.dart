import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  static const String themeKey = "theme_mode";

  ThemeMode themeMode = ThemeMode.light;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Called before the app starts
  Future<void> loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final darkTheme = prefs.getBool(themeKey) ?? false;
      
      themeMode = darkTheme ? ThemeMode.dark : ThemeMode.light;
      notifyListeners();
    } catch (e) {
      // The app still opens, with the default theme.
      debugPrint("Error in Load Theme Provider: $e");
    }
  }

  Future<void> toggleTheme(bool darkTheme) async {
    themeMode = darkTheme ? ThemeMode.dark : ThemeMode.light;
    _isLoading = true;
    notifyListeners();

    try {
      await saveTheme(darkTheme);
    } catch(e) {
      throw Exception("Error in Toggle Theme Provider: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveTheme(bool darkTheme) async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(themeKey, darkTheme);
    } catch(e) {
      throw Exception("Error in Save Theme Provider: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}