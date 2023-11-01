class GetReviewPurchaseResponse {
  bool? error;
  int? remainingAmount;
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
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? symSymbol;
  String? symSectorName;
  int? symId;
  int? allocatedAmount;
  String? stockCurrentPrice;
  bool? ladderExist;
  List<LadderData>? ladderData;

  Data(
      {this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSymbol,
      this.symSectorName,
      this.symId,
      this.allocatedAmount,
      this.stockCurrentPrice,
      this.ladderExist,
      this.ladderData});

  Data.fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSymbol = json['sym_symbol'];
    symSectorName = json['sym_sector_name'];
    symId = json['sym_id'];
    allocatedAmount = json['allocated_amount'];
    stockCurrentPrice = json['stockCurrentPrice'];
    ladderExist = json['ladderExist'];
    if (json['ladderData'] != null) {
      ladderData = <LadderData>[];
      json['ladderData'].forEach((v) {
        ladderData!.add(new LadderData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sym_issuer_name'] = this.symIssuerName;
    data['sym_security_id'] = this.symSecurityId;
    data['sym_group'] = this.symGroup;
    data['sym_exchange'] = this.symExchange;
    data['sym_security_name'] = this.symSecurityName;
    data['sym_symbol'] = this.symSymbol;
    data['sym_sector_name'] = this.symSectorName;
    data['sym_id'] = this.symId;
    data['allocated_amount'] = this.allocatedAmount;
    data['stockCurrentPrice'] = this.stockCurrentPrice;
    data['ladderExist'] = this.ladderExist;
    if (this.ladderData != null) {
      data['ladderData'] = this.ladderData!.map((v) => v.toJson()).toList();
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

  LadderData(
      {this.ladId,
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
      this.ladCreatedAt});

  LadderData.fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    userId = json['user_id'];
    ladLadderName = json['lad_ladder_name'];
    ladStockName = json['lad_stock_name'];
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladInitialPurchasePrice = json['lad_initial_purchase_price'];
    ladTargetPrice = json['lad_target_price'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladStatus = json['lad_status'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_id'] = this.ladId;
    data['user_id'] = this.userId;
    data['lad_ladder_name'] = this.ladLadderName;
    data['lad_stock_name'] = this.ladStockName;
    data['lad_initial_buy_quantity'] = this.ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = this.ladInitialPurchasePrice;
    data['lad_target_price'] = this.ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = this.ladDefaultBuySellQuantity;
    data['lad_minimum_price'] = this.ladMinimumPrice;
    data['lad_status'] = this.ladStatus;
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
    return data;
  }
}
