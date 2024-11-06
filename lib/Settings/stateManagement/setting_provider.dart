import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/settings_rest_api_service.dart';

class SettingProvider extends ChangeNotifier {
  String _selectedLadderCreationType = "advance";

  String get selectedLadderCreationType => _selectedLadderCreationType;

  SettingProvider() {
    _loadSelectedLadderCreationType();
  }

  TextEditingController subjectTextEditingController = TextEditingController(text: "");
  TextEditingController messageTextEditingController = TextEditingController(text: "");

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

  Future<String> sendContactSupportMain(String subject, String message) async {

    Map<String, dynamic> request = {
      "subject": subject,
      "message": message,
    };
    return await SettingRestApiService().SendContactSupport(request);

  }
}
