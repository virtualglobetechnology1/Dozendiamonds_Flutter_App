import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetReviewPurchaseResponse implements ApiRequestResponse {
  bool? error;
  String? remainingAmount;
  List<Data>? data;

  GetReviewPurchaseResponse({this.error, this.remainingAmount, this.data});

  @override
  GetReviewPurchaseResponse fromJson(Map<String, dynamic> json) {
    error = json['error'];
    remainingAmount = json['remainingAmount'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['remainingAmount'] = this.remainingAmount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? ladId;
  int? userId;
  String? ladLadderName;
  String? ladStockName;
  int? ladInitialBuyQuantity;
  String? ladMinimumPrice;
  String? ladStatus;
  String? ladInitialPurchasePrice;
  String? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  bool? ladMarketOrder;
  String? ladCashNeeded;
  String? ladMaxPurchaseCashGain;
  String? ladAvailableCash;
  String? ladCashInitialAllocated;
  int? ladStocksBoughtAfterInitalPurchase;
  String? ladCashGainForNewStock;
  String? ladCashGainForAllStock;
  String? ladCashGainForInitialPurchase;
  String? ladStepSize;
  bool? ladReinvestProfit;
  bool? ladTradingStatus;
  String? ladCreatedAt;
  bool? ladderExist;
  bool? isNewLadder;
  String? currentPrice;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.ladId,
      this.userId,
      this.ladLadderName,
      this.ladStockName,
      this.ladInitialBuyQuantity,
      this.ladMinimumPrice,
      this.ladStatus,
      this.ladInitialPurchasePrice,
      this.ladTargetPrice,
      this.ladDefaultBuySellQuantity,
      this.ladMarketOrder,
      this.ladCashNeeded,
      this.ladMaxPurchaseCashGain,
      this.ladAvailableCash,
      this.ladCashInitialAllocated,
      this.ladStocksBoughtAfterInitalPurchase,
      this.ladCashGainForNewStock,
      this.ladCashGainForAllStock,
      this.ladCashGainForInitialPurchase,
      this.ladStepSize,
      this.ladReinvestProfit,
      this.ladTradingStatus,
      this.ladCreatedAt,
      this.ladderExist,
      this.isNewLadder,
      this.currentPrice,
      this.isDeleted,
      this.createdAt,
      this.updatedAt});

  @override
  Data fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    userId = json['user_id'];
    ladLadderName = json['lad_ladder_name'];
    ladStockName = json['lad_stock_name'];
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladStatus = json['lad_status'];
    ladInitialPurchasePrice = json['lad_initial_purchase_price'];
    ladTargetPrice = json['lad_target_price'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladMarketOrder = json['lad_market_order'];
    ladCashNeeded = json['lad_cash_needed'];
    ladMaxPurchaseCashGain = json['lad_max_purchase_cash_gain'];
    ladAvailableCash = json['lad_available_cash'];
    ladCashInitialAllocated = json['lad_cash_initial_allocated'];
    ladStocksBoughtAfterInitalPurchase =
        json['lad_stocks_bought_after_inital_purchase'];
    ladCashGainForNewStock = json['lad_cash_gain_for_new_stock'];
    ladCashGainForAllStock = json['lad_cash_gain_for_all_stock'];
    ladCashGainForInitialPurchase = json['lad_cash_gain_for_initial_purchase'];
    ladStepSize = json['lad_step_size'];
    ladReinvestProfit = json['lad_reinvest_profit'];
    ladTradingStatus = json['lad_trading_status'];
    ladCreatedAt = json['lad_created_at'];
    ladderExist = json['ladderExist'];
    isNewLadder = json['is_new_ladder'];
    currentPrice = json['current_price'];
    isDeleted = json['is_deleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_id'] = this.ladId;
    data['user_id'] = this.userId;
    data['lad_ladder_name'] = this.ladLadderName;
    data['lad_stock_name'] = this.ladStockName;
    data['lad_initial_buy_quantity'] = this.ladInitialBuyQuantity;
    data['lad_minimum_price'] = this.ladMinimumPrice;
    data['lad_status'] = this.ladStatus;
    data['lad_initial_purchase_price'] = this.ladInitialPurchasePrice;
    data['lad_target_price'] = this.ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = this.ladDefaultBuySellQuantity;
    data['lad_market_order'] = this.ladMarketOrder;
    data['lad_cash_needed'] = this.ladCashNeeded;
    data['lad_max_purchase_cash_gain'] = this.ladMaxPurchaseCashGain;
    data['lad_available_cash'] = this.ladAvailableCash;
    data['lad_cash_initial_allocated'] = this.ladCashInitialAllocated;
    data['lad_stocks_bought_after_inital_purchase'] =
        this.ladStocksBoughtAfterInitalPurchase;
    data['lad_cash_gain_for_new_stock'] = this.ladCashGainForNewStock;
    data['lad_cash_gain_for_all_stock'] = this.ladCashGainForAllStock;
    data['lad_cash_gain_for_initial_purchase'] =
        this.ladCashGainForInitialPurchase;
    data['lad_step_size'] = this.ladStepSize;
    data['lad_reinvest_profit'] = this.ladReinvestProfit;
    data['lad_trading_status'] = this.ladTradingStatus;
    data['lad_created_at'] = this.ladCreatedAt;
    data['ladderExist'] = this.ladderExist;
    data['is_new_ladder'] = this.isNewLadder;
    data['current_price'] = this.currentPrice;
    data['is_deleted'] = this.isDeleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
