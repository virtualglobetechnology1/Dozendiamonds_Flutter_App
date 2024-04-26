import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

  enum ThemeController{
  Dark,
  Light
}
class ThemeProvider extends ChangeNotifier {
  bool _defaultTheme = false;
  final String _themeKey = 'defaultTheme';

  ThemeController _themeController = ThemeController.Dark;
  //enum created themeController
  // <-- old login-->
  // List<String> _themeController=['Dark','Light'];
  // String _themeControllerChanger='light';
// String get themeControllerChanger => _themeControllerChanger;
  // List<String> get themeController => _themeController;
    // set themeControllerChanger(String themeControllerChangerBunch){
  //   _themeControllerChanger = themeControllerChangerBunch;
  //   _saveTheme();
  //   notifyListeners();
  // }
  // <-->


  ThemeProvider() {
    _loadTheme();
  }
  

  ThemeController get themeController => _themeController;

  set themeController(ThemeController themeControllerBunch){
    _themeController = themeControllerBunch;
    _saveTheme();
    notifyListeners();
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
