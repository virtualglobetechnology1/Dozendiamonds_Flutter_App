import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../global/models/http_api_exception.dart';
import '../services/manage_brokers_rest_api_service.dart';

class ManageBrokersProvider extends ChangeNotifier {
  ManageBrokersProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  TextEditingController searchBrokerTextEditingController = TextEditingController(text: "");

  // List<String> brokerList = [
  //   "Upstox",
  //   "ICICI Securities",
  //   "IIFL",
  //   "Angel One",
  //   "Zerodha",
  // ];

  List<Map<String, dynamic>> brokerList = [
    {
      "broker_name" : "Upstox",
      "broker_image": "lib/manage_brokers/assets/upstox.jpeg",
      "is_login": true,
    },
    {
      "broker_name" : "ICICI Securities",
      "broker_image": "lib/manage_brokers/assets/icici.png",
      "is_login": false,
    },
    {
      "broker_name" : "Kotak Neo",
      "broker_image": "lib/manage_brokers/assets/kotak_neo.png",
      "is_login": false,
    },
    {
      "broker_name" : "SMC",
      "broker_image": "lib/manage_brokers/assets/smc_logo.png",
      "is_login": false,
    },
    {
      "broker_name" : "5Paisa",
      "broker_image": "lib/manage_brokers/assets/paach_paisa_logo.png",
      "is_login": false,
    },
    {
      "broker_name" : "IIFL",
      "broker_image": "lib/manage_brokers/assets/iifl.png",
      "is_login": false,
    },
    {
      "broker_name" : "Angel One",
      "broker_image": "lib/manage_brokers/assets/angel_one.png",
      "is_login": false,
    },
    {
      "broker_name" : "Motilal Oswal",
      "broker_image": "lib/manage_brokers/assets/motilal_oswal.jpg",
      "is_login": false,
    },
    {
      "broker_name" : "Zerodha",
      "broker_image": "lib/manage_brokers/assets/zerodha.jpeg",
      "is_login": false,
    },
    {
      "broker_name" : "Sharekhan",
      "broker_image": "lib/manage_brokers/assets/sherkhan.jpg",
      "is_login": false,
    },

  ];

  List<Map<String, dynamic>> _searchedBrokerList = [];

  List<Map<String, dynamic>> get searchedBrokerList => _searchedBrokerList;

  set searchedBrokerList(List<Map<String, dynamic>> value) {
    _searchedBrokerList = value;
    notifyListeners();
  }

  void searchBrokers(String query) {
    final filtered = brokerList.where((broker) {
      final brokerName = broker['broker_name']?.toLowerCase() ?? '';
      final input = query.toLowerCase();
      return brokerName.contains(input);
    }).toList();

    searchedBrokerList = filtered;
  }

}