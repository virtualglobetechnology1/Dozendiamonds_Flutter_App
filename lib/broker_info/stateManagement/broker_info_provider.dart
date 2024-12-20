import 'package:dozen_diamond/broker_info/models/get_customer_funds_and_margins_response.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../global/models/http_api_exception.dart';
import '../models/get_all_holdings_response.dart';
import '../models/get_customer_profile_response.dart';
import '../models/get_holdings_response.dart';
import '../services/broker_info_rest_api_service.dart';

class BrokerInfoProvider extends ChangeNotifier {
  BrokerInfoProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  String _selectedTab = "Profile"; // "Holdings", "Funds & Margins"

  String get selectedTab => _selectedTab;

  set selectedTab(String value) {
    _selectedTab = value;
    notifyListeners();
  }

  Future<bool> getHoldings() async {
    try {

      Map<String, dynamic> request = {
        "key": "value",
      };

      GetHoldingsResponse? res =
      await BrokerInfoRestApiService().getHoldings();

      if(res!.data!.message!.toLowerCase() == "success") {

        // Fluttertoast.showToast(msg: "");
        return true;
      } else {
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

  Future<bool> getAllHoldings() async {
    try {

      Map<String, dynamic> request = {
        "key": "value",
      };

      GetAllHoldingsResponse? res =
      await BrokerInfoRestApiService().getAllHoldings();

      if(res!.data!.message!.toLowerCase() == "success") {

        // Fluttertoast.showToast(msg: "");
        return true;
      } else {
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

  Future<bool> getCustomerFundsAndMargins() async {
    try {

      Map<String, dynamic> request = {
        "key": "value",
      };

      GetCustomerFundsAndMarginsResponse? res =
      await BrokerInfoRestApiService().getCustomerFundsAndMargins();

      if(res!.data!.message!.toLowerCase() == "success") {

        // Fluttertoast.showToast(msg: "");
        return true;
      } else {
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

  Future<bool> getCustomerProfile() async {
    try {

      Map<String, dynamic> request = {
        "key": "value",
      };

      GetCustomerProfileResponse? res =
      await BrokerInfoRestApiService().getCustomerProfile();

      if(res!.data!.message!.toLowerCase() == "success") {

        // Fluttertoast.showToast(msg: "");
        return true;
      } else {
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

}