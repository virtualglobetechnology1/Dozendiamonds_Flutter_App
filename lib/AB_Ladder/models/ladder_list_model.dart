import 'package:flutter/material.dart';

enum FilterOption { both, active, inactive }

class LadderListModel {
  String? stockName;
  List<Ladder> ladders;
  FilterOption selectedFilter;
  LadderListModel({
    this.stockName = "",
    this.selectedFilter = FilterOption.both,
    required this.ladders,
  });
}

class Ladder {
  double currentPrice;
  double targetPrice;
  double minimumPrice;
  int numberOfStepAboveInitialPurchase;
  int iBq;
  double initialPurchasePrice;
  int stockBoughtAfterInitialPurchase;
  int defaultBuySellQty;
  final String title;
  double ladCashGainForNewStock;
  double ladCostForAllStock;
  final String ladName;
  final String ladStockName;
  final FilterOption status;
  final String subTitle;
  double ladMaxPurchaseCashGain;
  final Color trailingcolor;
  double stepSize;
  final int ladderId;
  bool? reinvestProfit;
  bool isVisible;
  double ladCashInitialAllocated;
  bool? marketOrder;
  String? ladCashNeeded;
  String? ladCashAllocated;
  String? ladCashGain;
  String? ladExtraCash;
  String? ladCashAvailable;
  double? ladLastTradePrice;
  double? ladLastStepPrice;
  int? ladCurrentQuantiy;

  Ladder(
      {required this.currentPrice,
      required this.targetPrice,
      required this.minimumPrice,
      required this.title,
      required this.numberOfStepAboveInitialPurchase,
      this.trailingcolor = Colors.white,
      required this.status,
      required this.marketOrder,
      required this.isVisible,
      required this.reinvestProfit,
      required this.subTitle,
      required this.iBq,
      required this.ladderId,
      required this.defaultBuySellQty,
      required this.ladMaxPurchaseCashGain,
      required this.stepSize,
      required this.initialPurchasePrice,
      required this.stockBoughtAfterInitialPurchase,
      required this.ladCashGainForNewStock,
      required this.ladCostForAllStock,
      required this.ladName,
      required this.ladStockName,
      required this.ladCashNeeded,
      required this.ladCashInitialAllocated,
      required this.ladCashAllocated,
      required this.ladCashGain,
      required this.ladCurrentQuantiy,
      required this.ladExtraCash,
      required this.ladCashAvailable,
      required this.ladLastStepPrice,
      required this.ladLastTradePrice});
}
