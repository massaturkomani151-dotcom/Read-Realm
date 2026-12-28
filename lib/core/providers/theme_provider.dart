import 'package:flutter/material.dart';
import 'package:library_system/core/constants/app_keys.dart';
import 'package:library_system/main.dart';

class ThemeProvider extends ChangeNotifier {
  bool isDarkTheme = false;
  void loadTheme() {
    isDarkTheme = storage.getBool(AppKeys.isDarkThemeKey) ?? false;
    notifyListeners();
  }

  void toggleTheme() {
    isDarkTheme = !isDarkTheme;
    storage.setBool(AppKeys.isDarkThemeKey, isDarkTheme);
    notifyListeners();
  }
}
