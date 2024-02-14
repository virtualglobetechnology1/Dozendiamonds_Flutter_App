import '../../global/models/api_request_response.dart';

class UpdateLadderRequest implements ApiRequestResponse {
  int? ladId;
  double? ladMinimumPrice;
  String? ladStatus;
  int? ladInitialBuyQuantity;
  double? ladInitialPurchasePrice;
  double? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  String? ladStockName;
  String? ladLadderName;
  double? ladCashNeeded;
  double? ladMaxPurchaseCashGain;
  double? ladAvailableCash;
  double? ladStocksBoughtAfterInitalPurchase;
  double? ladCashGainForNewStock;
  double? ladCashGainForAllStock;
  double? ladCashGainForInitialPurchase;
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
    this.ladCashNeeded,
    this.ladMaxPurchaseCashGain,
    this.ladAvailableCash,
    this.ladStocksBoughtAfterInitalPurchase,
    this.ladCashGainForNewStock,
    this.ladCashGainForAllStock,
    this.ladStepSize,
    this.ladCashGainForInitialPurchase,
    this.ladReinvestProfit,
    this.ladMarketOrder,
  });

  @override
  UpdateLadderRequest fromJson(Map<String, dynamic> json) {
    return UpdateLadderRequest(
      ladId: json['lad_id'],
      ladMinimumPrice: json['lad_minimum_price'],
      ladStatus: json['lad_status'],
      ladInitialBuyQuantity: json['lad_initial_buy_quantity'],
      ladInitialPurchasePrice: json['lad_initial_purchase_price'],
      ladTargetPrice: json['lad_target_price'],
      ladDefaultBuySellQuantity: json['lad_default_buy_sell_quantity'],
      ladStockName: json['lad_stock_name'],
      ladLadderName: json['lad_ladder_name'],
      ladCashNeeded: json['lad_cash'],
      ladReinvestProfit: json['lad_reinvest_profit'],
      ladMarketOrder: json['lad_market_order'],
      ladMaxPurchaseCashGain: json['lad_max_purchase_cost'],
      ladAvailableCash: json['lad_allowcated_cash'],
      ladStocksBoughtAfterInitalPurchase:
          json['lad_stocks_bought_after_inital_purchase'],
      ladCashGainForNewStock: json['lad_cost_for_new_stock'],
      ladCashGainForAllStock: json['lad_cash_gain_for_all_stock'],
      ladStepSize: json['lad_step_size'],
      ladCashGainForInitialPurchase: json['lad_initial_purchase_cost'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['lad_step_size'] = ladStepSize;
    data['lad_reinvest_profit'] = ladReinvestProfit;
    data['lad_market_order'] = ladMarketOrder;
    data['lad_initial_purchase_cost'] = ladCashGainForInitialPurchase;
    data['lad_minimum_price'] = ladMinimumPrice;
    data['lad_status'] = ladStatus;
    data['lad_initial_buy_quantity'] = ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = ladInitialPurchasePrice;
    data['lad_target_price'] = ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = ladDefaultBuySellQuantity;
    data['lad_stock_name'] = ladStockName;
    data['lad_ladder_name'] = ladLadderName;
    data['lad_cash'] = ladCashNeeded;
    data['lad_max_purchase_cost'] = ladMaxPurchaseCashGain;
    data['lad_allowcated_cash'] = ladAvailableCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        ladStocksBoughtAfterInitalPurchase;
    data['lad_cost_for_new_stock'] = ladCashGainForNewStock;
    data['lad_cash_gain_for_all_stock'] = ladCashGainForAllStock;
    return data;
  }
}
