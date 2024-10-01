import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingProvider extends ChangeNotifier {
  String _selectedLadderCreationType = "advance";

  String get selectedLadderCreationType => _selectedLadderCreationType;

  SettingProvider() {
    _loadSelectedLadderCreationType();
  }

  set selectedLadderCreationType(String value) {
    _selectedLadderCreationType = value;
    _saveSelectedLadderCreationType(value);
    notifyListeners();
  }

  Future<void> _loadSelectedLadderCreationType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _selectedLadderCreationType =
        prefs.getString('selectedLadderCreationType') ?? "advance";
    notifyListeners();
  }

  Future<void> _saveSelectedLadderCreationType(String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLadderCreationType', value);
  }
}
