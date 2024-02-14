import '../../global/models/api_request_response.dart';

class GetLadderResponse implements ApiRequestResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetLadderResponse({this.data, this.status, this.msg});

  @override
  GetLadderResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
    return GetLadderResponse(msg: msg, data: data, status: status);
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class Data implements ApiRequestResponse {
  String? stockName;
  List<LadderData>? ladderData;

  Data({this.stockName, this.ladderData});

  @override
  Data fromJson(Map<String, dynamic> json) {
    return Data(
      stockName: json['stock_name'],
      ladderData: (json['ladder_data'] as List<dynamic>)
          .map((e) => LadderData().fromJson(e))
          .toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'stock_name': stockName,
      'ladder_data': ladderData?.map((e) => e.toJson()).toList(),
    };
  }
}

class LadderData implements ApiRequestResponse {
  int? ladId;
  String? ladCashInitialAllocated;
  int? userId;
  String? ladLadderName;
  String? initialPurchasePrice;
  int? ladInitialBuyQuantity;
  String? ladMinimumPrice;
  String? ladStatus;
  String? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  String? ladCashNeeded;
  String? ladMaxPurchaseCashGain;
  String? ladAvailableCash;
  int? ladStocksBoughtAfterInitalPurchase;
  String? ladCashGainForNewStock;
  String? ladCashGainForAllStock;
  String? ladCreatedAt;
  String? ladStepSize;
  bool? ladMarketOrder;
  bool? ladReinvestProfit;
  bool? ladTradingStatus;
  String? ladStockName;
  String? updatedAt;
  String? ladCashAllocated;
  int? ladCurrentQuantity;
  String? currentPrice;
  String? ladCashGain;
  String? ladExtraCash;

  LadderData(
      {this.ladId,
      this.ladCashInitialAllocated,
      this.userId,
      this.ladLadderName,
      this.initialPurchasePrice,
      this.ladInitialBuyQuantity,
      this.ladMinimumPrice,
      this.ladStatus,
      this.ladTargetPrice,
      this.ladDefaultBuySellQuantity,
      this.ladCashNeeded,
      this.ladMaxPurchaseCashGain,
      this.ladAvailableCash,
      this.ladStocksBoughtAfterInitalPurchase,
      this.ladCashGainForNewStock,
      this.ladCashGainForAllStock,
      this.ladCreatedAt,
      this.ladStepSize,
      this.ladMarketOrder,
      this.ladReinvestProfit,
      this.ladTradingStatus,
      this.ladStockName,
      this.updatedAt,
      this.ladCashAllocated,
      this.ladCurrentQuantity,
      this.currentPrice,
      this.ladCashGain,
      this.ladExtraCash});

  @override
  LadderData fromJson(Map<String, dynamic> json) {
    return LadderData(
      ladId: json['lad_id'],
      ladCashInitialAllocated: json['lad_cash_initial_allocated'],
      userId: json['user_id'],
      ladLadderName: json['lad_ladder_name'],
      initialPurchasePrice: json['Initial_purchase_price'],
      ladInitialBuyQuantity: json['lad_initial_buy_quantity'],
      ladMinimumPrice: json['lad_minimum_price'],
      ladStatus: json['lad_status'],
      ladTargetPrice: json['lad_target_price'],
      ladDefaultBuySellQuantity: json['lad_default_buy_sell_quantity'],
      ladCashNeeded: json['lad_cash_needed'],
      ladMaxPurchaseCashGain: json['lad_max_purchase_cash_gain'],
      ladAvailableCash: json['lad_available_cash'],
      ladStocksBoughtAfterInitalPurchase:
          json['lad_stocks_bought_after_inital_purchase'],
      ladCashGainForNewStock: json['lad_cash_gain_for_new_stock'],
      ladCashGainForAllStock: json['lad_cash_gain_for_all_stock'],
      ladCreatedAt: json['lad_created_at'],
      ladStepSize: json['lad_step_size'],
      ladMarketOrder: json['lad_market_order'],
      ladReinvestProfit: json['lad_reinvest_profit'],
      ladTradingStatus: json['lad_trading_status'],
      ladStockName: json['lad_stock_name'],
      updatedAt: json['updatedAt'],
      ladCashAllocated: json['lad_cash_allocated'],
      ladCurrentQuantity: json['lad_current_quantity'],
      currentPrice: json['current_price'],
      ladCashGain: json['lad_cash_gain'],
      ladExtraCash: json['lad_extra_cash'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'lad_id': ladId,
      'lad_cash_initial_allocated': ladCashInitialAllocated,
      'user_id': userId,
      'lad_ladder_name': ladLadderName,
      'Initial_purchase_price': initialPurchasePrice,
      'lad_initial_buy_quantity': ladInitialBuyQuantity,
      'lad_minimum_price': ladMinimumPrice,
      'lad_status': ladStatus,
      'lad_target_price': ladTargetPrice,
      'lad_default_buy_sell_quantity': ladDefaultBuySellQuantity,
      'lad_cash_needed': ladCashNeeded,
      'lad_max_purchase_cash_gain': ladMaxPurchaseCashGain,
      'lad_available_cash': ladAvailableCash,
      'lad_stocks_bought_after_inital_purchase':
          ladStocksBoughtAfterInitalPurchase,
      'lad_cash_gain_for_new_stock': ladCashGainForNewStock,
      'lad_cash_gain_for_all_stock': ladCashGainForAllStock,
      'lad_created_at': ladCreatedAt,
      'lad_step_size': ladStepSize,
      'lad_market_order': ladMarketOrder,
      'lad_reinvest_profit': ladReinvestProfit,
      'lad_trading_status': ladTradingStatus,
      'lad_stock_name': ladStockName,
      'updatedAt': updatedAt,
      'lad_cash_allocated': ladCashAllocated,
      'lad_current_quantity': ladCurrentQuantity,
      'current_price': currentPrice,
      'lad_cash_gain': ladCashGain,
      'lad_extra_cash': ladExtraCash,
    };
  }
}
