import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceManager {
  static const String LADDER_CREATION_TYPE = "ACCESS_TOKEN";

  static Future<void> saveLadderCreationType(String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(LADDER_CREATION_TYPE, value);
  }

  static Future<String?> getLadderCreationType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(LADDER_CREATION_TYPE);
  }

  static Future<String?> getCountryCurrency() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isCountryUsa') ?? false ? "\$" : "₹";
  }
}
