import '../../global/models/api_request_response.dart';

class GetAllUnsettledTradeListResponse extends ApiRequestResponse {
  bool? status;
  String? message;
  List<Data>? data;

  GetAllUnsettledTradeListResponse({this.status, this.message, this.data});
  @override
  GetAllUnsettledTradeListResponse fromJson(Map<String, dynamic> json) {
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
  int? tradeId;
  Null? prevTradeId;
  String? tradeType;
  String? tradeStatus;
  Null? tradePositionId;
  int? tradeUserId;
  int? tradeLadderId;
  int? tradeTotalUnits;
  String? tradeExecutionPrice;
  int? tradeAutomated;
  String? tradeTradingMode;
  int? tradeUnsettledTradeUnits;
  String? tradeCashGain;
  String? tradeRealizedProfit;
  String? tradeExtraCashGenerated;
  Null? tradePreviousTradeId;
  String? tradeExchange;
  int? tradeTickerId;
  String? tradeTicker;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.tradeId,
      this.prevTradeId,
      this.tradeType,
      this.tradeStatus,
      this.tradePositionId,
      this.tradeUserId,
      this.tradeLadderId,
      this.tradeTotalUnits,
      this.tradeExecutionPrice,
      this.tradeAutomated,
      this.tradeTradingMode,
      this.tradeUnsettledTradeUnits,
      this.tradeCashGain,
      this.tradeRealizedProfit,
      this.tradeExtraCashGenerated,
      this.tradePreviousTradeId,
      this.tradeExchange,
      this.tradeTickerId,
      this.tradeTicker,
      this.createdAt,
      this.updatedAt});
  @override
  Data fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    prevTradeId = json['prev_trade_id'];
    tradeType = json['trade_type'];
    tradeStatus = json['trade_status'];
    tradePositionId = json['trade_position_id'];
    tradeUserId = json['trade_user_id'];
    tradeLadderId = json['trade_ladder_id'];
    tradeTotalUnits = json['trade_total_units'];
    tradeExecutionPrice = json['trade_execution_price'];
    tradeAutomated = json['trade_automated'];
    tradeTradingMode = json['trade_trading_mode'];
    tradeUnsettledTradeUnits = json['trade_unsettled_trade_units'];
    tradeCashGain = json['trade_cash_gain'];
    tradeRealizedProfit = json['trade_realized_profit'];
    tradeExtraCashGenerated = json['trade_extra_cash_generated'];
    tradePreviousTradeId = json['trade_previous_trade_id'];
    tradeExchange = json['trade_exchange'];
    tradeTickerId = json['trade_ticker_id'];
    tradeTicker = json['trade_ticker'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['prev_trade_id'] = this.prevTradeId;
    data['trade_type'] = this.tradeType;
    data['trade_status'] = this.tradeStatus;
    data['trade_position_id'] = this.tradePositionId;
    data['trade_user_id'] = this.tradeUserId;
    data['trade_ladder_id'] = this.tradeLadderId;
    data['trade_total_units'] = this.tradeTotalUnits;
    data['trade_execution_price'] = this.tradeExecutionPrice;
    data['trade_automated'] = this.tradeAutomated;
    data['trade_trading_mode'] = this.tradeTradingMode;
    data['trade_unsettled_trade_units'] = this.tradeUnsettledTradeUnits;
    data['trade_cash_gain'] = this.tradeCashGain;
    data['trade_realized_profit'] = this.tradeRealizedProfit;
    data['trade_extra_cash_generated'] = this.tradeExtraCashGenerated;
    data['trade_previous_trade_id'] = this.tradePreviousTradeId;
    data['trade_exchange'] = this.tradeExchange;
    data['trade_ticker_id'] = this.tradeTickerId;
    data['trade_ticker'] = this.tradeTicker;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
