import 'package:flutter/material.dart';

import '../models/user_config_data.dart';
import '../models/user_config_data_response.dart';
import '../services/global_rest_api_service.dart';

class UserConfigProvider extends ChangeNotifier {
  UserConfigProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  UserConfigData _userConfigData = UserConfigData();

  UserConfigData get userConfigData => _userConfigData;

  set userConfigData(UserConfigData value) {
    _userConfigData = value;
    notifyListeners();
  }

  Future<void> getUserConfigData() async {

    print("inside getUserConfigData");
    try {

      UserConfigDataResponse? res =
      await GlobalRestApiService().getUserConfigData();

      if(res.status!) {
        userConfigData = res.data!;
      } else {

      }
    } catch (e) {

      throw e;
    }

  }
}