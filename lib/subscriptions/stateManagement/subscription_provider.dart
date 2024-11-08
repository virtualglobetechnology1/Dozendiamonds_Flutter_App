import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../global/models/http_api_exception.dart';
import '../models/subscribe_data.dart';
import '../models/subscribe_data_response.dart';
import '../service/subscription_rest_api_service.dart';

class SubscriptionProvider extends ChangeNotifier {
  SubscriptionProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  List<Map<String, dynamic>> subscriptionList = [
    {
      'plan_id': 'plan_PHwnUTiSs9Vctk',
      "subscription_name" : "Basic Plan", //"Rs. 1000 per month",
      "subscription_description": "You will get full app access with paper trading in this plan.",
      "subscription_price": 1000,
    },
    {
      'plan_id': 'plan_PHwnUTiSs9Vctk',
      "subscription_name" : "Advance Plan", //"Rs. 1000 per month",
      "subscription_description": "You will get full app access with paper trading in this plan.",
      "subscription_price": 5000,
    },
    // {
    //   "subscription_name" : "Gold Plan", //"Rs. 1000 per month",
    //   "subscription_description": "You will get full app access with paper trading in this plan.",
    //   "subscription_price": 10000,
    // },
    // {
    //   "subscription_name" : "Premium Plan", //"Rs. 1000 per month",
    //   "subscription_description": "You will get full app access with paper trading in this plan.",
    //   "subscription_price": 20000,
    // },
  ];

  SubscribeData _subscribeData = SubscribeData();

  SubscribeData get subscribeData => _subscribeData;

  set subscribeData(SubscribeData value) {
    _subscribeData = value;
    notifyListeners();
  }

  Future<bool> subscribe(String planId) async {
    try {

      Map<String, dynamic> request = {
        "plan_id": planId,
      };

      SubscribeDataResponse? res =
      await SubscriptionRestApiService().subscribe(request);

      if(res.status!) {
        subscribeData = res.data!;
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