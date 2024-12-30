import 'package:flutter/material.dart';

import '../models/app_config_response.dart';
import '../models/http_api_exception.dart';
import '../services/global_rest_api_service.dart';

class AppConfigProvider extends ChangeNotifier {
  AppConfigProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  AppConfigResponse _appConfigData = AppConfigResponse();

  AppConfigResponse get appConfigData => _appConfigData;

  set appConfigData(AppConfigResponse value) {
    _appConfigData = value;
    notifyListeners();
  }

  Future<bool> getAppConfig() async {
    print("inside getAppConfig");
    try {


      AppConfigResponse? res =
      await GlobalRestApiService().getAppConfig();



      appConfigData = res;
      print("below is dataddd");
      print(appConfigData.logo?.ddUrl);
      print(appConfigData.versionServer);
      print(appConfigData.versionBackend);
      print(appConfigData.versionFrontend);

      return true;

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      return false;
    }
  }

}