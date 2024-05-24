import 'package:dozen_diamond/ZB_accountInfoBar/services/account_info_bar_rest_api_service.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../models/get_account_details_response.dart';

class CustomHomeAppBarProvider extends ChangeNotifier {
  GetUserAccountDetailsResponse? _getUserAccountDetails;
  bool _isExpanded = false;
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Dozen Diamonds',
    packageName: 'Unknown',
    version: '',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  bool? get isExpanded => _isExpanded;

  PackageInfo get packageInfo => _packageInfo;

  AccountInfoBarRestApiService _accountInfoBarRestApiService =
      AccountInfoBarRestApiService();

  void onTapOfAppBar() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  Future<void> getAppPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    _packageInfo = info;
    notifyListeners();
  }

  GetUserAccountDetailsResponse? get getUserAccountDetails =>
      _getUserAccountDetails;

  Future<bool> fetchUserAccountDetails() async {
    try {
      _getUserAccountDetails =
          await _accountInfoBarRestApiService.getUserAccountDetails();
      ApiStateProvider().resetApiRetry();
      notifyListeners();
      if (_getUserAccountDetails!.status!) {
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  void getAppDetails() {}
}
