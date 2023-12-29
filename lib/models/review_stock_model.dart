import 'package:flutter/material.dart';

class ReviewStocksModel {
  int? ladId;
  int? userId;
  String? ladLadderName;
  String? ladStockName;
  int? ladInitialBuyQuantity;
  String? ladInitialPurchasePrice;
  String? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  String? ladMinimumPrice;
  String? ladStatus;
  bool? ladMarketOrder;
  String? ladCash;
  String? ladMaxPurchaseCost;
  String? ladAllowcatedCash;
  String? ladAlwCash;
  String? ladStocksBoughtAfterInitalPurchase;
  String? ladCostForNewStock;
  String? ladCostForAllStock;
  String? ladInitialPurchaseCost;
  int? ladStepSize;
  bool? ladReinvestProfit;
  bool? ladTradingStatus;
  String? ladCreatedAt;
  String? createdAt;
  String? updatedAt;
  bool? ladderExist;
  bool? isNewLadder;
  String? currentPrice;
  TextEditingController? allocatedAmountController;

  ReviewStocksModel({
    this.ladId,
    this.userId,
    this.ladLadderName,
    this.ladStockName,
    this.ladInitialBuyQuantity,
    this.ladInitialPurchasePrice,
    this.ladTargetPrice,
    this.ladDefaultBuySellQuantity,
    this.ladMinimumPrice,
    this.ladStatus,
    this.ladMarketOrder,
    this.ladCash,
    this.ladMaxPurchaseCost,
    this.ladAllowcatedCash,
    this.ladAlwCash,
    this.ladStocksBoughtAfterInitalPurchase,
    this.ladCostForNewStock,
    this.ladCostForAllStock,
    this.ladInitialPurchaseCost,
    this.ladStepSize,
    this.ladReinvestProfit,
    this.ladTradingStatus,
    this.ladCreatedAt,
    this.createdAt,
    this.updatedAt,
    this.ladderExist,
    this.isNewLadder,
    this.currentPrice,
    this.allocatedAmountController,
  });
}
