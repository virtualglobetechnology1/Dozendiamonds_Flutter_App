import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../global/models/http_api_exception.dart';
import '../models/generate_order_data.dart';
import '../models/generate_order_data_response.dart';
import '../models/subscribe_data.dart';
import '../models/subscribe_data_response.dart';
import '../models/subscription_plan_data.dart';
import '../models/subscription_plan_data_response.dart';
import '../models/verify_payment_response.dart';
import '../service/subscription_rest_api_service.dart';

class SubscriptionProvider extends ChangeNotifier {
  SubscriptionProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  List<SubscriptionPlanData> _subscriptionList = [];

  List<SubscriptionPlanData> get subscriptionList => _subscriptionList;

  set subscriptionList(List<SubscriptionPlanData> value) {
    _subscriptionList = value;
    notifyListeners();
  }

  GenerateOrderData _generateOrderData = GenerateOrderData();

  GenerateOrderData get generateOrderData => _generateOrderData;

  set generateOrderData(GenerateOrderData value) {
    _generateOrderData = value;
    notifyListeners();

  } // List<Map<String, dynamic>> subscriptionList = [
    // {
    //   'plan_id': 'plan_PHwnUTiSs9Vctk',
    //   "subscription_name" : "Basic Plan", //"Rs. 1000 per month",
    //   "subscription_description": "You will get full app access with paper trading in this plan.",
    //   "subscription_price": 1000,
    // },
  //   {
  //     'plan_id': 'plan_PHwnUTiSs9Vctk',
  //     "subscription_name" : "Advance Plan", //"Rs. 1000 per month",
  //     "subscription_description": "You will get full app access with paper trading in this plan.",
  //     "subscription_price": 5000,
  //   },
  //   // {
  //   //   "subscription_name" : "Gold Plan", //"Rs. 1000 per month",
  //   //   "subscription_description": "You will get full app access with paper trading in this plan.",
  //   //   "subscription_price": 10000,
  //   // },
  //   // {
  //   //   "subscription_name" : "Premium Plan", //"Rs. 1000 per month",
  //   //   "subscription_description": "You will get full app access with paper trading in this plan.",
  //   //   "subscription_price": 20000,
  //   // },
  // ];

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

  Future<bool> getSubscriptionPlans() async {
    try {

      SubscriptionPlanDataResponse? res =
      await SubscriptionRestApiService().getSubscriptionPlans();

      if(res.status!) {

        subscriptionList = res.data ?? [];
        return true;
      } else {
        // subscriptionList = [SubscriptionPlanData(
        //   subscriptionPlanId: 2,
        //   subscriptionPlanName: "Basic Plan",
        //   subscriptionPlanAmount: 100,
        //   subscriptionPlanDescription: "You will get full app access with paper trading in this plan.",
        //
        //
        // )];
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      // subscriptionList = [SubscriptionPlanData(
      //   subscriptionPlanId: 1,
      //   subscriptionPlanName: "Basic Plan",
      //   subscriptionPlanAmount: 100,
      //   subscriptionPlanDescription: "You will get full app access with paper trading in this plan.",
      //
      //
      // )];
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

  Future<bool> createOrder(String planId) async {
    try {

      Map<String, dynamic> request = {
        "plan_id": planId,
      };

      GenerateOrderDataResponse? res =
      await SubscriptionRestApiService().createOrder(request);

      if(res.status!) {
        generateOrderData = res.data!;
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

  Future<bool> verifyPayment(String? orderId, String? paymentId, String? signature) async {
    print("in verifyPayment");
    print(orderId);
    print(paymentId);
    print(signature);

    try {

      Map<String, dynamic> request = {
        'razorpay_order_id': orderId,
        'razorpay_payment_id': paymentId,
        'razorpay_signature': signature,
      };

      VerifyPaymentResponse? res =
      await SubscriptionRestApiService().verifyPayment(request);

      if(res.status!) {

        Fluttertoast.showToast(msg: res.message ?? "Payment successfully done");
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