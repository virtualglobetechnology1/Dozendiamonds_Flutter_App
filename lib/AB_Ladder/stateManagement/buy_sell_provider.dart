import 'package:flutter/material.dart';

class BuySellProvider with ChangeNotifier {
  int buy = 0;
  int sell = 0;
  double diff = 0.0;
  double firstBuyingTrade = 0.0;

  void updateBuySells(int buyQty, int sellQty) {
    print("updating buy and sell $buyQty and sell $sellQty");
    buy = buyQty;
    sell = sellQty;
  }

  void updatePurchaseCost(double diffBuySellSum) {
    print("updating diffBuySellSum: $diffBuySellSum");
    diff = diffBuySellSum;
  }

  void updateFirstBuyingTrade(double fBT) {
    firstBuyingTrade = fBT;
  }
}
