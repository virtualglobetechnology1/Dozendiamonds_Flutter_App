import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetLadderResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  List<Data>? data;

  GetLadderResponse({this.status, this.message, this.data});
  @override
  GetLadderResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  String? stockName;
  String? currentPrice;
  List<LadderData>? ladderData;

  Data({this.stockName, this.currentPrice, this.ladderData});
  @override
  Data fromJson(Map<String, dynamic> json) {
    stockName = json['stock_name'];
    currentPrice = json['current_price'];
    if (json['ladder_data'] != null) {
      ladderData = <LadderData>[];
      json['ladder_data'].forEach((v) {
        ladderData!.add(new LadderData().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_name'] = this.stockName;
    data['current_price'] = this.currentPrice;
    if (this.ladderData != null) {
      data['ladder_data'] = this.ladderData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LadderData implements ApiRequestResponse {
  int? ladId;
  int? ladUserId;
  int? ladDefinitionId;
  int? ladPositionId;
  String? ladTicker;
  String? ladName;
  String? ladStatus;
  int? ladTickerId;
  String? ladExchange;
  String? ladTradingMode;
  String? ladCashAllocated;
  String? ladStepSize;
  String? ladCashGain;
  String? ladCashLeft;
  String? ladLastTradePrice;
  Null? ladLastTradeOrderPrice;
  String? ladMinimumPrice;
  String? ladExtraCashGenerated;
  String? ladRealizedProfit;
  int? ladInitialBuyQuantity;
  int? ladDefaultBuySellQuantity;
  String? ladTargetPrice;
  int? ladNumOfStepsAbove;
  int? ladNumOfStepsBelow;
  String? ladCashNeeded;
  String? ladInitialBuyPrice;
  int? ladCurrentQuantity;
  int? ladInitialBuyExecuted;
  int? ladRecentTradeId;
  int? ladReinvestExtraCash;

  LadderData(
      {this.ladId,
      this.ladUserId,
      this.ladDefinitionId,
      this.ladPositionId,
      this.ladTicker,
      this.ladName,
      this.ladStatus,
      this.ladTickerId,
      this.ladExchange,
      this.ladTradingMode,
      this.ladCashAllocated,
      this.ladStepSize,
      this.ladCashGain,
      this.ladCashLeft,
      this.ladLastTradePrice,
      this.ladLastTradeOrderPrice,
      this.ladMinimumPrice,
      this.ladExtraCashGenerated,
      this.ladRealizedProfit,
      this.ladInitialBuyQuantity,
      this.ladDefaultBuySellQuantity,
      this.ladTargetPrice,
      this.ladNumOfStepsAbove,
      this.ladNumOfStepsBelow,
      this.ladCashNeeded,
      this.ladInitialBuyPrice,
      this.ladCurrentQuantity,
      this.ladInitialBuyExecuted,
      this.ladRecentTradeId,
      this.ladReinvestExtraCash});
  @override
  LadderData fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    ladUserId = json['lad_user_id'];
    ladDefinitionId = json['lad_definition_id'];
    ladPositionId = json['lad_position_id'];
    ladTicker = json['lad_ticker'];
    ladName = json['lad_name'];
    ladStatus = json['lad_status'];
    ladTickerId = json['lad_ticker_id'];
    ladExchange = json['lad_exchange'];
    ladTradingMode = json['lad_trading_mode'];
    ladCashAllocated = json['lad_cash_allocated'];
    ladStepSize = json['lad_step_size'];
    ladCashGain = json['lad_cash_gain'];
    ladCashLeft = json['lad_cash_left'];
    ladLastTradePrice = json['lad_last_trade_price'];
    ladLastTradeOrderPrice = json['lad_last_trade_order_price'];
    ladMinimumPrice = json['lad_minimum_price'];
    ladExtraCashGenerated = json['lad_extra_cash_generated'];
    ladRealizedProfit = json['lad_realized_profit'];
    ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    ladTargetPrice = json['lad_target_price'];
    ladNumOfStepsAbove = json['lad_num_of_steps_above'];
    ladNumOfStepsBelow = json['lad_num_of_steps_below'];
    ladCashNeeded = json['lad_cash_needed'];
    ladInitialBuyPrice = json['lad_initial_buy_price'];
    ladCurrentQuantity = json['lad_current_quantity'];
    ladInitialBuyExecuted = json['lad_initial_buy_executed'];
    ladRecentTradeId = json['lad_recent_trade_id'];
    ladReinvestExtraCash = json['lad_reinvest_extra_cash'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_id'] = this.ladId;
    data['lad_user_id'] = this.ladUserId;
    data['lad_definition_id'] = this.ladDefinitionId;
    data['lad_position_id'] = this.ladPositionId;
    data['lad_ticker'] = this.ladTicker;
    data['lad_name'] = this.ladName;
    data['lad_status'] = this.ladStatus;
    data['lad_ticker_id'] = this.ladTickerId;
    data['lad_exchange'] = this.ladExchange;
    data['lad_trading_mode'] = this.ladTradingMode;
    data['lad_cash_allocated'] = this.ladCashAllocated;
    data['lad_step_size'] = this.ladStepSize;
    data['lad_cash_gain'] = this.ladCashGain;
    data['lad_cash_left'] = this.ladCashLeft;
    data['lad_last_trade_price'] = this.ladLastTradePrice;
    data['lad_last_trade_order_price'] = this.ladLastTradeOrderPrice;
    data['lad_minimum_price'] = this.ladMinimumPrice;
    data['lad_extra_cash_generated'] = this.ladExtraCashGenerated;
    data['lad_realized_profit'] = this.ladRealizedProfit;
    data['lad_initial_buy_quantity'] = this.ladInitialBuyQuantity;
    data['lad_default_buy_sell_quantity'] = this.ladDefaultBuySellQuantity;
    data['lad_target_price'] = this.ladTargetPrice;
    data['lad_num_of_steps_above'] = this.ladNumOfStepsAbove;
    data['lad_num_of_steps_below'] = this.ladNumOfStepsBelow;
    data['lad_cash_needed'] = this.ladCashNeeded;
    data['lad_initial_buy_price'] = this.ladInitialBuyPrice;
    data['lad_current_quantity'] = this.ladCurrentQuantity;
    data['lad_initial_buy_executed'] = this.ladInitialBuyExecuted;
    data['lad_recent_trade_id'] = this.ladRecentTradeId;
    data['lad_reinvest_extra_cash'] = this.ladReinvestExtraCash;
    return data;
  }
}
