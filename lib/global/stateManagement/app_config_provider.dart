import 'dart:io';

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../functions/utils.dart';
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

  handleAppUpdate(BuildContext context) async {
    print("in handle app update");
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    int buildNumber = int.parse(packageInfo.buildNumber);
    print("below is build details");
    print(buildNumber);

    String updateUrl = "";
    int appBuildNumber = 0;
    bool forceUpdate = true;

    if (Platform.isIOS) {
      forceUpdate = appConfigData.data?.iosForceUpdate ?? false;
      updateUrl = appConfigData.data?.iosUpdateUrl ??
          "https://apps.apple.com/in/app/dozen-diamonds-kosh/id6739197055";
      appBuildNumber = appConfigData.data?.iosBuildNumber ?? 0;
    } else {
      forceUpdate = appConfigData.data?.androidForceUpdate ?? false;
      updateUrl = appConfigData.data?.androidUpdateUrl ??
          "https://play.google.com/store/apps/details?id=com.dozen_diamonds.kosh&hl=en";
      appBuildNumber = appConfigData.data?.androidBuildNumber ?? 0;
    }

    print(buildNumber);
    print(appBuildNumber);

    if (buildNumber < appBuildNumber) {
      Utility().showUpdate(context, forceUpdate.toString(), updateUrl);
    }
  }

  Future<bool> getAppConfig() async {
    print("inside getAppConfig");
    try {
      AppConfigResponse? res = await GlobalRestApiService().getAppConfig();

      appConfigData = res;
      print("below is dataddd");
      print(appConfigData.data?.logo?.ddUrl);
      print(appConfigData.data?.versionServer);
      print(appConfigData.data?.versionBackend);
      print(appConfigData.data?.versionFrontend);
      print(appConfigData.data?.iosUpdateUrl);
      print(appConfigData.data?.iosBuildNumber);
      print(appConfigData.data?.androidUpdateUrl);
      print(appConfigData.data?.androidBuildNumber);

      return true;
    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      return false;
    }
  }

  Future<bool> checkServerStatus() async {
    print("inside checkServerStatus");
    try {
      bool res = await GlobalRestApiService().checkServerStatus();

      return res;
    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      return false;
    }
  }
}
