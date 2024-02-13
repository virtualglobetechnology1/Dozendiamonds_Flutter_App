import 'package:flutter/material.dart';

class LadderListModel {
  double currentPrice;
  double targetPrice;
  double minimumPrice;
  int iBq;
  double initialPurchasePrice;
  int stockBoughtAfterInitialPurchase;
  int defaultBuySellQty;
  final String title;
  double ladCashGainForNewStock;
  double ladCostForAllStock;
  final String ladName;
  final String ladStockName;
  final String status;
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
  int? ladCurrentQuantiy;

  LadderListModel({
    required this.currentPrice,
    required this.targetPrice,
    required this.minimumPrice,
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
  });
}
