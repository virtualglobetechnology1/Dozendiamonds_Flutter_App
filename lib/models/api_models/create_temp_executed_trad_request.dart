class CreateTempExecutedTradRequest {
  double? tradCurrentPrice;
  double? tradTargetPrice;
  double? tradMinimumPrice;
  int? tradIbq;
  double? tradInitialPurchasePrice;
  double? tradStockBoughtAfterInitialPurchase;
  int? tradDefaultBuySellQty;
  double? tradInitialPurchaseCost;
  double? tradCashForLadder;
  String? tradLadName;
  String? tradLadStockName;
  String? tradStatus;
  double? tradMaxPurchaseCost;
  String? tradTrailingcolor;
  double? tradTradePrice;
  double? tradStepSize;
  double? tradAllocatedCash;

  CreateTempExecutedTradRequest({
    this.tradCurrentPrice,
    this.tradTargetPrice,
    this.tradMinimumPrice,
    this.tradIbq,
    this.tradInitialPurchasePrice,
    this.tradStockBoughtAfterInitialPurchase,
    this.tradDefaultBuySellQty,
    this.tradInitialPurchaseCost,
    this.tradCashForLadder,
    this.tradLadName,
    this.tradLadStockName,
    this.tradStatus,
    this.tradMaxPurchaseCost,
    this.tradTrailingcolor,
    this.tradTradePrice,
    this.tradStepSize,
    this.tradAllocatedCash,
  });

  CreateTempExecutedTradRequest.fromJson(Map<String, dynamic> json) {
    tradCurrentPrice = json['trad_current_price'];
    tradTargetPrice = json['trad_target_price'];
    tradMinimumPrice = json['trad_minimum_price'];
    tradIbq = json['trad_ibq'];
    tradInitialPurchasePrice = json['trad_initial_purchase_price'];
    tradStockBoughtAfterInitialPurchase =
        json['trad_stock_bought_after_initial_purchase'];
    tradDefaultBuySellQty = json['trad_default_buy_sell_qty'];
    tradInitialPurchaseCost = json['trad_initial_purchase_cost'];
    tradCashForLadder = json['trad_cash_for_ladder'];
    tradLadName = json['trad_lad_name'];
    tradLadStockName = json['trad_lad_stock_name'];
    tradStatus = json['trad_status'];
    tradMaxPurchaseCost = json['trad_max_purchase_cost'];
    tradTrailingcolor = json['trad_trailingcolor'];
    tradTradePrice = json['trad_trade_price'];
    tradStepSize = json['trad_step_size'];
    tradAllocatedCash = json['trad_allocated_cash'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_current_price'] = tradCurrentPrice;
    data['trad_target_price'] = tradTargetPrice;
    data['trad_minimum_price'] = tradMinimumPrice;
    data['trad_ibq'] = tradIbq;
    data['trad_initial_purchase_price'] = tradInitialPurchasePrice;
    data['trad_stock_bought_after_initial_purchase'] =
        tradStockBoughtAfterInitialPurchase;
    data['trad_default_buy_sell_qty'] = tradDefaultBuySellQty;
    data['trad_initial_purchase_cost'] = tradInitialPurchaseCost;
    data['trad_cash_for_ladder'] = tradCashForLadder;
    data['trad_lad_name'] = tradLadName;
    data['trad_lad_stock_name'] = tradLadStockName;
    data['trad_status'] = tradStatus;
    data['trad_max_purchase_cost'] = tradMaxPurchaseCost;
    data['trad_trailingcolor'] = tradTrailingcolor;
    data['trad_trade_price'] = tradTradePrice;
    data['trad_step_size'] = tradStepSize;
    data['trad_allocated_cash'] = tradAllocatedCash;
    return data;
  }
}
