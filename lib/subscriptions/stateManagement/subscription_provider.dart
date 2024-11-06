import 'package:flutter/material.dart';

class SubscriptionProvider extends ChangeNotifier {
  SubscriptionProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  List<Map<String, dynamic>> subscriptionList = [
    {
      "subscription_name" : "Basic Plan", //"Rs. 1000 per month",
      "subscription_description": "You will get full app access with paper trading in this plan.",
      "subscription_price": 1000,
    },
    {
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

}