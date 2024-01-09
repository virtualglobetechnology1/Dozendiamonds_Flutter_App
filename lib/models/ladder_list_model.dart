import 'package:flutter/material.dart';

class LadderListModel {
  double currentPrice;
  double targetPrice;
  double minimumPrice;
  int iBq;
  double initialPurchasePrice;
  double stockBoughtAfterInitialPurchase;
  int defaultBuySellQty;
  double initialPurchaseCost;
  double cashForladder;
  final String title;
  double ladCashGainForNewStock;
  double ladCostForAllStock;
  final String ladName;
  final String ladStockName;
  final String status;
  final String subTitle;
  double maxPurchaseCost;
  final Color trailingcolor;
  final double tradePrice;
  double stepSize;
  final int ladderId;
  bool? reinvestProfit;
  bool isVisible;
  double allocatedCash;
  bool? marketOrder;
  String? ladCashNeededSpent;
  String? ladCashNeededSpentFrom;

  LadderListModel(
      {required this.currentPrice,
      required this.targetPrice,
      required this.minimumPrice,
      this.tradePrice = 0.0,
      required this.title,
      this.trailingcolor = Colors.white,
      required this.status,
      required this.marketOrder,
      required this.isVisible,
      required this.reinvestProfit,
      required this.subTitle,
      required this.iBq,
      required this.ladderId,
      required this.defaultBuySellQty,
      required this.initialPurchaseCost,
      required this.cashForladder,
      required this.maxPurchaseCost,
      required this.stepSize,
      required this.initialPurchasePrice,
      required this.stockBoughtAfterInitialPurchase,
      required this.ladCashGainForNewStock,
      required this.ladCostForAllStock,
      required this.ladName,
      required this.ladStockName,
      required this.ladCashNeededSpent,
      required this.ladCashNeededSpentFrom,
      required this.allocatedCash});
}
