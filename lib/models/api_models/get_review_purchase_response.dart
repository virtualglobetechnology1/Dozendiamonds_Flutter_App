class GetReviewPurchaseResponse {
  bool? error;
  String? remainingAmount;
  List<Data>? data;

  GetReviewPurchaseResponse({this.error, this.remainingAmount, this.data});

  GetReviewPurchaseResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    remainingAmount = json['remainingAmount'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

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

class Data {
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
  bool? ladderExist;
  bool? isNewLadder;
  String? currentPrice;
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
      this.ladderExist,
      this.isNewLadder,
      this.currentPrice,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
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
    ladCash = json['lad_cash'];
    ladMaxPurchaseCost = json['lad_max_purchase_cost'];
    ladAllowcatedCash = json['lad_allowcated_cash'];
    ladAlwCash = json['lad_alw_cash'];
    ladStocksBoughtAfterInitalPurchase =
        json['lad_stocks_bought_after_inital_purchase'];
    ladCostForNewStock = json['lad_cost_for_new_stock'];
    ladCostForAllStock = json['lad_cost_for_all_stock'];
    ladInitialPurchaseCost = json['lad_initial_purchase_cost'];
    ladStepSize = json['lad_step_size'];
    ladReinvestProfit = json['lad_reinvest_profit'];
    ladTradingStatus = json['lad_trading_status'];
    ladCreatedAt = json['lad_created_at'];
    ladderExist = json['ladderExist'];
    isNewLadder = json['is_new_ladder'];
    currentPrice = json['current_price'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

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
    data['lad_cash'] = this.ladCash;
    data['lad_max_purchase_cost'] = this.ladMaxPurchaseCost;
    data['lad_allowcated_cash'] = this.ladAllowcatedCash;
    data['lad_alw_cash'] = this.ladAlwCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        this.ladStocksBoughtAfterInitalPurchase;
    data['lad_cost_for_new_stock'] = this.ladCostForNewStock;
    data['lad_cost_for_all_stock'] = this.ladCostForAllStock;
    data['lad_initial_purchase_cost'] = this.ladInitialPurchaseCost;
    data['lad_step_size'] = this.ladStepSize;
    data['lad_reinvest_profit'] = this.ladReinvestProfit;
    data['lad_trading_status'] = this.ladTradingStatus;
    data['lad_created_at'] = this.ladCreatedAt;
    data['ladderExist'] = this.ladderExist;
    data['is_new_ladder'] = this.isNewLadder;
    data['current_price'] = this.currentPrice;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
