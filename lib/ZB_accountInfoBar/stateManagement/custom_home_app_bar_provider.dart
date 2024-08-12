import 'dart:convert';

import 'package:dozen_diamond/ZB_accountInfoBar/models/account_info_bar_field_visibility.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/services/account_info_bar_rest_api_service.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/get_account_details_response.dart';

class CustomHomeAppBarProvider extends ChangeNotifier {
  GetUserAccountDetailsResponse? _getUserAccountDetails;
  AccountInfoBarFieldVisibility _accountInfoBarFieldVisibility =
      AccountInfoBarFieldVisibility();
  bool _isExpanded = false;
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Dozen Diamonds',
    packageName: 'Unknown',
    version: '',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );
  double _accountInfoBarHeight = 370;

  double get accountInfoBarHeight => _accountInfoBarHeight;

  bool? get isExpanded => _isExpanded;

  PackageInfo get packageInfo => _packageInfo;

  AccountInfoBarFieldVisibility get accountInfoBarFieldVisibility =>
      _accountInfoBarFieldVisibility;

  AccountInfoBarRestApiService _accountInfoBarRestApiService =
      AccountInfoBarRestApiService();

  void getFieldVisibilityOfAccountInfoBar() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey("account_info_bar_field_visibility")) {
      _accountInfoBarFieldVisibility = AccountInfoBarFieldVisibility().fromJson(
          jsonDecode(prefs.getString("account_info_bar_field_visibility")!));
      adjustAccountInfoBarHeight();
      notifyListeners();
    } else {
      prefs.setString("account_info_bar_field_visibility",
          jsonEncode(AccountInfoBarFieldVisibility().toJson()));
      adjustAccountInfoBarHeight();
      notifyListeners();
    }
  }

  void adjustAccountInfoBarHeight() {
    _accountInfoBarHeight = 370;

    _accountInfoBarHeight +=
        _accountInfoBarFieldVisibility.numberOfFieldsVisible() * 25;
  }

  void updateAccountInfoBarFieldVisibility(
      AccountInfoBarFieldVisibility newFieldVisibility) async {
    _accountInfoBarFieldVisibility = newFieldVisibility;
    adjustAccountInfoBarHeight();
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("account_info_bar_field_visibility",
        jsonEncode(_accountInfoBarFieldVisibility.toJson()));
  }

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

  void calculatePortfolioCashCalculations() {}
}
