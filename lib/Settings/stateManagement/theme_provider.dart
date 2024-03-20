import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _defaultTheme = false;
  final String _themeKey = 'defaultTheme';

  ThemeProvider() {
    _loadTheme();
  }
  bool get defaultTheme => _defaultTheme;

  set defaultTheme(bool defaultThemeBunch) {
    _defaultTheme = defaultThemeBunch;
    _saveTheme();
    notifyListeners();
  }

  Future<void> _saveTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, _defaultTheme);
  }

  Future<void> _loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _defaultTheme = prefs.getBool(_themeKey) ?? false;
    notifyListeners();
  }
}
