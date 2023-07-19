class CreateLadderRequest {
  int? ladInitialBuyQuantity;
  double? ladInitialPurchasePrice;
  double? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  double? ladMinimumPrice;
  String? ladStockName;
  double? ladCash;
  double? ladMaxPurchaseCost;
  double? ladAllowcatedCash;
  double? ladStepSize;
  double? ladStocksBoughtAfterInitalPurchase;
  double? ladCostForNewStock;
  double? ladCostForAllStock;
  double? ladInitialPurchaseCost;
  String? ladStatus;
  bool? ladMarketOrder;

  CreateLadderRequest({
    this.ladInitialBuyQuantity,
    this.ladInitialPurchasePrice,
    this.ladTargetPrice,
    this.ladDefaultBuySellQuantity,
    this.ladMinimumPrice,
    this.ladStockName,
    this.ladCash,
    this.ladStepSize,
    this.ladMaxPurchaseCost,
    this.ladAllowcatedCash,
    this.ladStocksBoughtAfterInitalPurchase,
    this.ladCostForNewStock,
    this.ladCostForAllStock,
    this.ladInitialPurchaseCost,
    this.ladStatus,
    this.ladMarketOrder,
  });

  CreateLadderRequest.fromJson(Map<String, dynamic> json) {
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladInitialPurchasePrice = json['lad_initial_purchase_price'];
    ladTargetPrice = json['lad_target_price'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladStockName = json['lad_stock_name'];
    ladMarketOrder = json['lad_market_order'];
    ladCash = json['lad_cash'];
    ladStepSize = json['lad_step_size'];
    ladMaxPurchaseCost = json['lad_max_purchase_cost'];
    ladAllowcatedCash = json['lad_allowcated_cash'];
    ladStocksBoughtAfterInitalPurchase =
        json['lad_stocks_bought_after_inital_purchase'];
    ladCostForNewStock = json['lad_cost_for_new_stock'];
    ladCostForAllStock = json['lad_cost_for_all_stock'];
    ladInitialPurchaseCost = json['lad_initial_purchase_cost'];
    ladStatus = json['lad_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_initial_buy_quantity'] = ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = ladInitialPurchasePrice;
    data['lad_target_price'] = ladTargetPrice;
    data['lad_market_order'] = ladMarketOrder;
    data['lad_default_buy_sell_quantity'] = ladDefaultBuySellQuantity;
    data['lad_minimum_price'] = ladMinimumPrice;
    data['lad_stock_name'] = ladStockName;
    data['lad_cash'] = ladCash;
    data['lad_step_size'] = ladStepSize;
    data['lad_max_purchase_cost'] = ladMaxPurchaseCost;
    data['lad_allowcated_cash'] = ladAllowcatedCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        ladStocksBoughtAfterInitalPurchase;
    data['lad_cost_for_new_stock'] = ladCostForNewStock;
    data['lad_cost_for_all_stock'] = ladCostForAllStock;
    data['lad_initial_purchase_cost'] = ladInitialPurchaseCost;
    if (ladStatus != null) {
      data['lad_status'] = ladStatus;
    }
    return data;
  }
}
