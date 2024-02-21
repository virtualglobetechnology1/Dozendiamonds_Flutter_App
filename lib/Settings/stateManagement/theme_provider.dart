import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _defaultTheme = false;

  bool get defaultTheme => _defaultTheme;

  set defaultTheme(bool defaultThemeBunch) {
    _defaultTheme = defaultThemeBunch;
    notifyListeners();
  }
}
