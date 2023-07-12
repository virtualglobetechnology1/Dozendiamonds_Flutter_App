class CreateTempExecutedTradResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateTempExecutedTradResponse({this.data, this.status, this.msg});

  CreateTempExecutedTradResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  int? tradId;
  double? tradCurrentPrice;
  double? tradTargetPrice;
  int? tradMinimumPrice;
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
  int? tradStepSize;
  bool? tradReinvestProfit;
  double? tradAllocatedCash;
  int? userId;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.tradId,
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
      this.tradReinvestProfit,
      this.tradAllocatedCash,
      this.userId,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    tradId = json['trad_id'];
    tradCurrentPrice =
        double.tryParse(json['trad_current_price'].toString()) ?? 0.0;
    tradTargetPrice =
        double.tryParse(json['trad_target_price'].toString()) ?? 0.0;
    tradMinimumPrice = int.tryParse(json['trad_minimum_price'].toString()) ?? 0;
    tradIbq = json['trad_ibq'];
    tradInitialPurchasePrice =
        double.tryParse(json['trad_initial_purchase_price'].toString()) ?? 0.0;
    tradStockBoughtAfterInitialPurchase = double.tryParse(
            json['trad_stock_bought_after_initial_purchase'].toString()) ??
        0.0;
    tradDefaultBuySellQty =
        int.tryParse(json['trad_default_buy_sell_qty'].toString()) ?? 0;
    tradInitialPurchaseCost =
        double.tryParse(json['trad_initial_purchase_cost'].toString()) ?? 0.0;
    tradCashForLadder =
        double.tryParse(json['trad_cash_for_ladder'].toString()) ?? 0.0;
    tradLadName = json['trad_lad_name'];
    tradLadStockName = json['trad_lad_stock_name'];
    tradStatus = json['trad_status'];
    tradMaxPurchaseCost =
        double.tryParse(json['trad_max_purchase_cost'].toString()) ?? 0.0;
    tradTradePrice =
        double.tryParse(json['trad_trade_price'].toString()) ?? 0.0;
    tradStepSize = json['trad_step_size'];
    tradReinvestProfit = json['trad_reinvest_profit'];
    tradAllocatedCash =
        double.tryParse(json['trad_allocated_cash'].toString()) ?? 0.0;
    userId = json['user_id'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_id'] = tradId;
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
    data['trad_reinvest_profit'] = tradReinvestProfit;
    data['trad_allocated_cash'] = tradAllocatedCash;
    data['user_id'] = userId;
    data['updatedAt'] = updatedAt;
    data['createdAt'] = createdAt;
    return data;
  }
}
