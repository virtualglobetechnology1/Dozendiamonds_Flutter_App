class UpdateLadderRequest {
  int? ladId;
  double? ladMinimumPrice;
  String? ladStatus;
  int? ladInitialBuyQuantity;
  double? ladInitialPurchasePrice;
  double? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  String? ladStockName;
  String? ladLadderName;
  double? ladCash;
  double? ladMaxPurchaseCost;
  double? ladAllowcatedCash;
  double? ladStocksBoughtAfterInitalPurchase;
  double? ladCostForNewStock;
  double? ladCostForAllStock;
  double? ladInitialPurchaseCost;
  double? ladStepSize;
  bool? ladReinvestProfit;
  bool? ladMarketOrder;

  UpdateLadderRequest({
    this.ladId,
    this.ladMinimumPrice,
    this.ladStatus,
    this.ladInitialBuyQuantity,
    this.ladInitialPurchasePrice,
    this.ladTargetPrice,
    this.ladDefaultBuySellQuantity,
    this.ladStockName,
    this.ladLadderName,
    this.ladCash,
    this.ladMaxPurchaseCost,
    this.ladAllowcatedCash,
    this.ladStocksBoughtAfterInitalPurchase,
    this.ladCostForNewStock,
    this.ladCostForAllStock,
    this.ladStepSize,
    this.ladInitialPurchaseCost,
    this.ladReinvestProfit,
    this.ladMarketOrder,
  });

  UpdateLadderRequest.fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladStatus = json['lad_status'];
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladInitialPurchasePrice = json['lad_initial_purchase_price'];
    ladTargetPrice = json['lad_target_price'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladStockName = json['lad_stock_name'];
    ladLadderName = json['lad_ladder_name'];
    ladCash = json['lad_cash'];
    ladReinvestProfit = json['lad_reinvest_profit'];
    ladMarketOrder = json['lad_market_order'];
    ladMaxPurchaseCost = json['lad_max_purchase_cost'];
    ladAllowcatedCash = json['lad_allowcated_cash'];
    ladStocksBoughtAfterInitalPurchase =
        json['lad_stocks_bought_after_inital_purchase'];
    ladCostForNewStock = json['lad_cost_for_new_stock'];
    ladCostForAllStock = json['lad_cost_for_all_stock'];
    ladStepSize = json['lad_step_size'];
    ladInitialPurchaseCost = json['lad_initial_purchase_cost'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['lad_step_size'] = ladStepSize;
    data['lad_reinvest_profit'] = ladReinvestProfit;
    data['lad_market_order'] = ladMarketOrder;
    data['lad_initial_purchase_cost'] = ladInitialPurchaseCost;
    data['lad_minimum_price'] = ladMinimumPrice;
    data['lad_status'] = ladStatus;
    data['lad_initial_buy_quantity'] = ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = ladInitialPurchasePrice;
    data['lad_target_price'] = ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = ladDefaultBuySellQuantity;
    data['lad_stock_name'] = ladStockName;
    data['lad_ladder_name'] = ladLadderName;
    data['lad_cash'] = ladCash;
    data['lad_max_purchase_cost'] = ladMaxPurchaseCost;
    data['lad_allowcated_cash'] = ladAllowcatedCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        ladStocksBoughtAfterInitalPurchase;
    data['lad_cost_for_new_stock'] = ladCostForNewStock;
    data['lad_cost_for_all_stock'] = ladCostForAllStock;
    return data;
  }
}
