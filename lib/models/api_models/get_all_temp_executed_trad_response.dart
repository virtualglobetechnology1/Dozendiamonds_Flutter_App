class GetAllTempExecutedTradResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetAllTempExecutedTradResponse({this.data, this.status, this.msg});

  GetAllTempExecutedTradResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  String? tradStockName;
  List<Trads>? trads;

  Data({this.tradStockName, this.trads});

  Data.fromJson(Map<String, dynamic> json) {
    tradStockName = json['trad_stock_name'];
    if (json['trads'] != null) {
      trads = <Trads>[];
      json['trads'].forEach((v) {
        trads!.add(Trads.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_stock_name'] = tradStockName;
    if (trads != null) {
      data['trads'] = trads!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Trads {
  int? tradId;
  double? tradCurrentPrice;
  int? userId;
  double? tradTargetPrice;
  int? tradMinimumPrice;
  int? tradIbq;
  double? tradInitialPurchasePrice;
  double? tradStockBoughtAfterInitialPurchase;
  int? tradDefaultBuySellQty;
  double? tradInitialPurchaseCost;
  double? tradCashForLadder;
  String? tradStringTitle;
  double? tradladCashNeededGainForNewStock;
  double? tradLadCostForAllStock;
  String? tradLadName;
  String? tradLadStockName;
  String? tradStatus;
  String? tradSubTitle;
  double? tradMaxPurchaseCost;
  String? tradTrailingcolor;
  double? tradTradePrice;
  int? tradStepSize;
  bool? tradReinvestProfit;
  bool? tradIsVisible;
  double? tradAllocatedCash;
  bool? tradMarketOrder;
  String? createdAt;
  String? updatedAt;

  Trads(
      {this.tradId,
      this.tradCurrentPrice,
      this.userId,
      this.tradTargetPrice,
      this.tradMinimumPrice,
      this.tradIbq,
      this.tradInitialPurchasePrice,
      this.tradStockBoughtAfterInitialPurchase,
      this.tradDefaultBuySellQty,
      this.tradInitialPurchaseCost,
      this.tradCashForLadder,
      this.tradStringTitle,
      this.tradladCashNeededGainForNewStock,
      this.tradLadCostForAllStock,
      this.tradLadName,
      this.tradLadStockName,
      this.tradStatus,
      this.tradSubTitle,
      this.tradMaxPurchaseCost,
      this.tradTrailingcolor,
      this.tradTradePrice,
      this.tradStepSize,
      this.tradReinvestProfit,
      this.tradIsVisible,
      this.tradAllocatedCash,
      this.tradMarketOrder,
      this.createdAt,
      this.updatedAt});

  Trads.fromJson(Map<String, dynamic> json) {
    tradId = json['trad_id'];
    tradCurrentPrice =
        double.tryParse(json['trad_current_price'].toString()) ?? 0.0;
    userId = json['user_id'];
    tradTargetPrice =
        double.tryParse(json['trad_target_price'].toString()) ?? 0.0;
    tradMinimumPrice = json['trad_minimum_price'];
    tradIbq = json['trad_ibq'];
    tradInitialPurchasePrice =
        double.tryParse(json['trad_initial_purchase_price'].toString()) ?? 0.0;
    tradStockBoughtAfterInitialPurchase = double.tryParse(
            json['trad_stock_bought_after_initial_purchase'].toString()) ??
        0.0;
    tradDefaultBuySellQty = json['trad_default_buy_sell_qty'];
    tradInitialPurchaseCost =
        double.tryParse(json['trad_initial_purchase_cost'].toString()) ?? 0.0;
    tradCashForLadder =
        double.tryParse(json['trad_cash_for_ladder'].toString()) ?? 0.0;
    tradStringTitle = json['trad_string_title'];
    tradLadName = json['trad_lad_name'];
    tradLadStockName = json['trad_lad_stock_name'];
    tradStatus = json['trad_status'];
    tradSubTitle = json['trad_sub_title'];
    tradMaxPurchaseCost =
        double.tryParse(json['trad_max_purchase_cost'].toString()) ?? 0.0;
    tradTradePrice =
        double.tryParse(json['trad_trade_price'].toString()) ?? 0.0;
    tradStepSize = json['trad_step_size'];
    tradReinvestProfit = json['trad_reinvest_profit'];
    tradAllocatedCash =
        double.tryParse(json['trad_allocated_cash'].toString()) ?? 0.0;
    tradMarketOrder = json['trad_market_order'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_id'] = tradId;
    data['trad_current_price'] = tradCurrentPrice;
    data['user_id'] = userId;
    data['trad_target_price'] = tradTargetPrice;
    data['trad_minimum_price'] = tradMinimumPrice;
    data['trad_ibq'] = tradIbq;
    data['trad_initial_purchase_price'] = tradInitialPurchasePrice;
    data['trad_stock_bought_after_initial_purchase'] =
        tradStockBoughtAfterInitialPurchase;
    data['trad_default_buy_sell_qty'] = tradDefaultBuySellQty;
    data['trad_initial_purchase_cost'] = tradInitialPurchaseCost;
    data['trad_cash_for_ladder'] = tradCashForLadder;
    data['trad_string_title'] = tradStringTitle;
    data['trad_lad_cost_for_new_stock'] = tradladCashNeededGainForNewStock;
    data['trad_lad_cost_for_all_stock'] = tradLadCostForAllStock;
    data['trad_lad_name'] = tradLadName;
    data['trad_lad_stock_name'] = tradLadStockName;
    data['trad_status'] = tradStatus;
    data['trad_sub_title'] = tradSubTitle;
    data['trad_max_purchase_cost'] = tradMaxPurchaseCost;
    data['trad_trailingcolor'] = tradTrailingcolor;
    data['trad_trade_price'] = tradTradePrice;
    data['trad_step_size'] = tradStepSize;
    data['trad_reinvest_profit'] = tradReinvestProfit;
    data['trad_is_visible'] = tradIsVisible;
    data['trad_allocated_cash'] = tradAllocatedCash;
    data['trad_market_order'] = tradMarketOrder;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
