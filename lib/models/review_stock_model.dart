import 'package:flutter/material.dart';

class ReviewStocksModel {
  final String stockName;
  final String currentPrice;
  String noOfStocks;
  final String investmentAmount;
  final String symSecurityId;
  final double allocatedAmount;
  final String remainingAmount;
  final TextEditingController targetPriceEditingController;
  bool highlightTargetPrice;
  final TextEditingController intialPurchasePriceEditingController;
  final double stockUpperLimit;
  bool isMarketOrder;

  ReviewStocksModel({
    required this.stockName,
    this.symSecurityId = "",
    this.highlightTargetPrice = false,
    required this.currentPrice,
    required this.noOfStocks,
    this.isMarketOrder = false,
    required this.targetPriceEditingController,
    required this.intialPurchasePriceEditingController,
    this.allocatedAmount = 0.0,
    required this.investmentAmount,
    required this.remainingAmount,
    required this.stockUpperLimit,
  });
}
