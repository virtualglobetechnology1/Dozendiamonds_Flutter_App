import 'package:flutter/material.dart';

class WatchlistProvider extends ChangeNotifier {
  WatchlistProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  List<Map<String, dynamic>> watchlist = [
    {
      "name": "ZOMATO",
      "issuer_name": "ZOMATO LIMITED",
      "exchange": "BSE",
      "price": 174.52,
      "change": 1.24,
      "isPositive": true
    },
    {
      "name": "TCS",
      "issuer_name": "TATA CONSULTANCY SERVICES",
      "exchange": "BSE",
      "price": 2820.15,
      "change": -15.78,
      "isPositive": false},
    {
      "name": "WIPRO",
      "price": 3517.43,
      "issuer_name": "WIPRO",
      "exchange": "BSE",
      "change": 8.24,
      "isPositive": true
    },
    {
      "name": "TCS",
      "issuer_name": "TATA CONSULTANCY SERVICES",
      "exchange": "BSE",
      "price": 2820.15,
      "change": -15.78,
      "isPositive": false
    },
    {
      "name": "TCS",
      "price": 2820.15,
      "issuer_name": "TATA CONSULTANCY SERVICES",
      "exchange": "BSE",
      "change": -15.78,
      "isPositive": false
    },
    {
      "name": "WIPRO",
      "issuer_name": "WIPRO",
      "exchange": "BSE",
      "price": 3517.43,
      "change": 8.24,
      "isPositive": true
    },
    {
      "name": "TCS",
      "issuer_name": "TATA CONSULTANCY SERVICES",
      "exchange": "BSE",
      "price": 2820.15,
      "change": -15.78,
      "isPositive": false
    },
    {
      "name": "WIPRO",
      "issuer_name": "WIPRO",
      "exchange": "BSE",
      "price": 3517.43,
      "change": 8.24,
      "isPositive": true
    },
    {
      "name": "WIPRO",
      "issuer_name": "WIPRO",
      "exchange": "BSE",
      "price": 3517.43,
      "change": 8.24,
      "isPositive": true
    },
    {
      "name": "TCS",
      "issuer_name": "TATA CONSULTANCY SERVICES",
      "exchange": "BSE",
      "price": 2820.15,
      "change": -15.78,
      "isPositive": false
    },
    {
      "name": "WIPRO",
      "issuer_name": "WIPRO",
      "exchange": "BSE",
      "price": 3517.43,
      "change": 8.24,
      "isPositive": true
    },
  ];


}