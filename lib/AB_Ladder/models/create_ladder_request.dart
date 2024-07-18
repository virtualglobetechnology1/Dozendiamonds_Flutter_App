import '../../global/models/api_request_response.dart';

class CreateLadderRequest implements ApiRequestResponse {
  String? ladStockName;
  int? ladInitialBuyQuantity;
  double? ladInitialPurchasePrice;
  double? ladTargetPrice;
  int? ladDefaultBuySellQuantity;
  double? ladMinimumPrice;
  bool? ladMarketOrder;
  double? ladCashNeeded;
  double? ladMaxPurchaseCashGain;
  double? ladAvailableCash;
  int? ladStocksBoughtAfterInitalPurchase;
  double? ladCashGainForNewStock;
  double? ladCashGainForAllStock;
  double? ladCashGainForInitialPurchase;
  double? ladStepSize;
  int? securityCode;
  int? ladNumOfStepsAboveInitial;
  CreateLadderRequest({
    this.ladStockName,
    this.ladInitialBuyQuantity,
    this.securityCode,
    this.ladInitialPurchasePrice,
    this.ladTargetPrice,
    this.ladDefaultBuySellQuantity,
    this.ladMinimumPrice,
    this.ladMarketOrder,
    this.ladCashNeeded,
    this.ladMaxPurchaseCashGain,
    this.ladAvailableCash,
    this.ladStocksBoughtAfterInitalPurchase,
    this.ladCashGainForNewStock,
    this.ladCashGainForAllStock,
    this.ladCashGainForInitialPurchase,
    this.ladStepSize,
    this.ladNumOfStepsAboveInitial,
  });
  @override
  CreateLadderRequest fromJson(Map<String, dynamic> json) {
    return CreateLadderRequest(
        ladStockName: json['lad_stock_name'],
        ladInitialBuyQuantity: json['lad_initial_buy_quantity'],
        ladInitialPurchasePrice: json['lad_initial_purchase_price'],
        ladTargetPrice: json['lad_target_price'],
        ladDefaultBuySellQuantity: json['lad_default_buy_sell_quantity'],
        ladMinimumPrice: json['lad_minimum_price'],
        ladMarketOrder: json['lad_market_order'],
        ladCashNeeded: json['lad_cash_needed'],
        ladMaxPurchaseCashGain: json['lad_max_purchase_cash_gain'],
        ladAvailableCash: json['lad_available_cash'],
        ladStocksBoughtAfterInitalPurchase:
            json['lad_stocks_bought_after_inital_purchase'],
        ladCashGainForNewStock: json['lad_cash_gain_for_new_stock'],
        ladCashGainForAllStock: json['lad_cash_gain_for_all_stock'],
        ladCashGainForInitialPurchase:
            json['lad_cash_gain_for_initial_purchase'],
        ladStepSize: json['lad_step_size'],
        securityCode: json['security_code'],
        ladNumOfStepsAboveInitial: json['lad_num_of_steps_above_initial']);
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_stock_name'] = this.ladStockName;
    data['lad_initial_buy_quantity'] = this.ladInitialBuyQuantity;
    data['lad_initial_purchase_price'] = this.ladInitialPurchasePrice;
    data['lad_target_price'] = this.ladTargetPrice;
    data['lad_default_buy_sell_quantity'] = this.ladDefaultBuySellQuantity;
    data['lad_minimum_price'] = this.ladMinimumPrice;
    data['lad_market_order'] = this.ladMarketOrder;
    data['lad_cash_needed'] = this.ladCashNeeded;
    data['lad_max_purchase_cash_gain'] = this.ladMaxPurchaseCashGain;
    data['lad_available_cash'] = this.ladAvailableCash;
    data['lad_stocks_bought_after_inital_purchase'] =
        this.ladStocksBoughtAfterInitalPurchase;
    data['lad_cash_gain_for_new_stock'] = this.ladCashGainForNewStock;
    data['lad_cash_gain_for_all_stock'] = this.ladCashGainForAllStock;
    data['lad_cash_gain_for_initial_purchase'] =
        this.ladCashGainForInitialPurchase;
    data['lad_step_size'] = this.ladStepSize;
    data['security_code'] = this.securityCode;
    data['lad_num_of_steps_above_initial'] = this.ladNumOfStepsAboveInitial;
    return data;
  }
}
