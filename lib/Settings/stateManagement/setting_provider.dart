import 'package:flutter/material.dart';

class SettingProvider extends ChangeNotifier {

  String _selectedLadderCreationType = "";

  String get selectedLadderCreationType => _selectedLadderCreationType;

  set selectedLadderCreationType(String value) {
    _selectedLadderCreationType = value;
    notifyListeners();
  }
}