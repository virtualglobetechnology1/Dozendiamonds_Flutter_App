class GetLadderResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetLadderResponse({this.data, this.status, this.msg});

  GetLadderResponse.fromJson(Map<String, dynamic> json) {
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
  String? stockName;
  List<LadderData>? ladderData;

  Data({this.stockName, this.ladderData});

  Data.fromJson(Map<String, dynamic> json) {
    stockName = json['stock_name'];
    if (json['ladder_data'] != null) {
      ladderData = <LadderData>[];
      json['ladder_data'].forEach((v) {
        ladderData!.add(LadderData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stock_name'] = stockName;
    if (ladderData != null) {
      data['ladder_data'] = ladderData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LadderData {
  int? ladId;
  int? userId;
  String? ladLadderName;
  String? ladStockName;
  int? ladInitialBuyQuantity;
  double? ladInitialPurchasePrice;
  double? initialPurchasePrice;
  double? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  double? ladMinimumPrice;
  bool? ladMarketOrder;
  String? ladStatus;
  double? ladCashNeeded;
  double? ladStepSize;
  double? ladMaxPurchaseCashGain;
  double? ladAvailableCash;
  double? ladStocksBoughtAfterInitalPurchase;
  double? ladCashGainForNewStock;
  double? ladCostForAllStock;
  double? ladCashGainForInitialPurchase;
  String? ladCreatedAt;
  String? ladCashNeededSpent;
  String? ladCashNeededSpentFrom;
  bool? ladReinvestProfit;

  LadderData(
      {this.ladId,
      this.userId,
      this.ladLadderName,
      this.ladStockName,
      this.initialPurchasePrice,
      this.ladInitialBuyQuantity,
      this.ladInitialPurchasePrice,
      this.ladTargetPrice,
      this.ladMarketOrder,
      this.ladDefaultBuySellQuantity,
      this.ladMinimumPrice,
      this.ladStatus,
      this.ladCashNeeded,
      this.ladStepSize,
      this.ladMaxPurchaseCashGain,
      this.ladAvailableCash,
      this.ladStocksBoughtAfterInitalPurchase,
      this.ladCashGainForNewStock,
      this.ladCostForAllStock,
      this.ladCashGainForInitialPurchase,
      this.ladCreatedAt,
      this.ladReinvestProfit,
      this.ladCashNeededSpent,
      this.ladCashNeededSpentFrom});

  LadderData.fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    userId = json['user_id'];
    ladLadderName = json['lad_ladder_name'];
    ladStockName = json['lad_stock_name'];
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladInitialPurchasePrice =
        double.tryParse(json['lad_initial_purchase_price'].toString()) ?? 0.0;
    initialPurchasePrice =
        double.tryParse(json['initial_purchase_price'].toString()) ?? 0.0;
    ladMarketOrder = json['lad_market_order'];
    ladTargetPrice =
        double.tryParse(json['lad_target_price'].toString()) ?? 0.0;
    ladReinvestProfit = json['lad_reinvest_profit'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladMinimumPrice =
        double.tryParse(json['lad_minimum_price'].toString()) ?? 0.0;
    ladStatus = json['lad_status'];
    ladCashNeeded = double.tryParse(json['lad_cash'].toString()) ?? 0.0;
    ladStepSize = double.tryParse(json['lad_step_size'].toString()) ?? 0.0;
    ladMaxPurchaseCashGain =
        double.tryParse(json['lad_max_purchase_cost'].toString()) ?? 0.0;
    ladAvailableCash =
        double.tryParse(json['lad_allowcated_cash'].toString()) ?? 0.0;
    ladStocksBoughtAfterInitalPurchase = double.tryParse(
            json['lad_stocks_bought_after_inital_purchase'].toString()) ??
        0.0;
    ladCashGainForNewStock =
        double.tryParse(json['lad_cost_for_new_stock'].toString()) ?? 0.0;
    ladCostForAllStock =
        double.tryParse(json['lad_cost_for_all_stock'].toString()) ?? 0.0;
    ladCashGainForInitialPurchase =
        double.tryParse(json['lad_initial_purchase_cost'].toString()) ?? 0.0;
    ladCreatedAt = json['lad_created_at'];
    ladCashNeededSpentFrom = json['lad_cash_spent_from'];
    ladCashNeededSpent = json['lad_cash_spent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['user_id'] = userId;
    data['lad_ladder_name'] = ladLadderName;
    data['lad_stock_name'] = ladStockName;
    data['lad_market_order'] = ladMarketOrder;
    data['lad_initial_buy_quantity'] = ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = ladInitialPurchasePrice;
    data['initial_purchase_price'] = initialPurchasePrice;
    data['lad_target_price'] = ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = ladDefaultBuySellQuantity;
    data['lad_minimum_price'] = ladMinimumPrice;
    data['lad_status'] = ladStatus;
    data['lad_cash'] = ladCashNeeded;
    data['lad_step_size'] = ladStepSize;
    data['lad_max_purchase_cost'] = ladMaxPurchaseCashGain;
    data['lad_allowcated_cash'] = ladAvailableCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        ladStocksBoughtAfterInitalPurchase;
    data['lad_cost_for_new_stock'] = ladCashGainForNewStock;
    data['lad_cost_for_all_stock'] = ladCostForAllStock;
    data['lad_initial_purchase_cost'] = ladCashGainForInitialPurchase;
    data['lad_created_at'] = ladCreatedAt;
    data['lad_reinvest_profit'] = ladReinvestProfit;
    data['lad_cash_spent_from'] = ladCashNeededSpentFrom;
    data['ladCashNeededSpent'] = ladCashNeededSpent;
    return data;
  }
}
