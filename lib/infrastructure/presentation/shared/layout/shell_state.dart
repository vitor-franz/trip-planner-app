import 'package:flutter/material.dart';

/// Holds which of the app's main sections is being shown.
class ShellState with ChangeNotifier {
  int _index = 0;

  /// Index of the section being shown, in the order of the bottom navigation.
  int get index => _index;

  set index(int value) {
    _index = value;
    notifyListeners();
  }
}
