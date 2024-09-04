import 'package:dozen_diamond/global/models/api_request_response.dart';

class CreateLadderRequest extends ApiRequestResponse {
  int? ladSymId;
  String? ladCashAllocated;
  double? ladCashGain;
  String? ladStatus;
  double? ladCashLeft;
  String? ladMinimumPrice;
  int? ladInitailBuyQuantity;
  int? ladDefaultBuySellQuantity;
  String? ladTargetPrice;
  int? ladNumOfStepsAbove;
  int? ladNumOfStepsBelow;
  String? ladCashNeeded;
  String? ladTradingMode;
  double? ladInitailBuyPrice;

  CreateLadderRequest(
      {this.ladSymId,
      this.ladCashAllocated,
      this.ladCashGain,
      this.ladStatus,
      this.ladCashLeft,
      this.ladMinimumPrice,
      this.ladInitailBuyQuantity,
      this.ladDefaultBuySellQuantity,
      this.ladTargetPrice,
      this.ladNumOfStepsAbove,
      this.ladNumOfStepsBelow,
      this.ladCashNeeded,
      this.ladTradingMode,
      this.ladInitailBuyPrice});

  CreateLadderRequest fromJson(Map<String, dynamic> json) {
    ladSymId = json['lad_sym_id'];
    ladCashAllocated = json['lad_cash_allocated'];
    ladCashGain = json['lad_cash_gain'];
    ladStatus = json['lad_status'];
    ladCashLeft = json['lad_cash_left'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladInitailBuyQuantity = json['lad_initail_buy_quantity'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladTargetPrice = json['lad_target_price'];
    ladNumOfStepsAbove = json['lad_num_of_steps_above'];
    ladNumOfStepsBelow = json['lad_num_of_steps_below'];
    ladCashNeeded = json['lad_cash_needed'];
    ladTradingMode = json['lad_trading_mode'];
    ladInitailBuyPrice = json['lad_initail_buy_price'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_sym_id'] = this.ladSymId;
    data['lad_cash_allocated'] = this.ladCashAllocated;
    data['lad_cash_gain'] = this.ladCashGain;
    data['lad_status'] = this.ladStatus;
    data['lad_cash_left'] = this.ladCashLeft;
    data['lad_minimum_price'] = this.ladMinimumPrice;
    data['lad_initail_buy_quantity'] = this.ladInitailBuyQuantity;
    data['lad_default_buy_sell_quantity'] = this.ladDefaultBuySellQuantity;
    data['lad_target_price'] = this.ladTargetPrice;
    data['lad_num_of_steps_above'] = this.ladNumOfStepsAbove;
    data['lad_num_of_steps_below'] = this.ladNumOfStepsBelow;
    data['lad_cash_needed'] = this.ladCashNeeded;
    data['lad_trading_mode'] = this.ladTradingMode;
    data['lad_initail_buy_price'] = this.ladInitailBuyPrice;
    return data;
  }
}
