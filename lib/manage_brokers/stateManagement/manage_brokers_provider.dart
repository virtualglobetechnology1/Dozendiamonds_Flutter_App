import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../global/models/http_api_exception.dart';
import '../services/manage_brokers_rest_api_service.dart';

class ManageBrokersProvider extends ChangeNotifier {
  ManageBrokersProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  List<String> brokerList = [
    "Upstox",
    "IIFL",
    "Angel One",
    "Zerodha",
  ];

}