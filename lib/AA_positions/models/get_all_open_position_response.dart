import '../../global/models/api_request_response.dart';

class GetAllOpenPositionsResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  List<Data>? data;

  GetAllOpenPositionsResponse({this.status, this.message, this.data});
  @override
  GetAllOpenPositionsResponse fromJson(Map<String, dynamic> json) {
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
  int? postnId;
  int? postnTotalQuantity;
  String? postnTicker;
  int? postnUserId;
  String? postnPositionStatus;
  String? postnExchange;
  String? postnTradingMode;
  String? postnCashAllocated;
  String? postnAveragePurchasePrice;
  String? postnCashLeft;
  int? postnAutomated;
  String? postnCashGain;
  String? postnRealizedProfit;
  String? postnCashNeeded;
  String? postnExtraCashGenerated;
  int? postnNumberOfLadders;
  int? postnTickerId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.postnId,
      this.postnTotalQuantity,
      this.postnTicker,
      this.postnUserId,
      this.postnPositionStatus,
      this.postnExchange,
      this.postnTradingMode,
      this.postnCashAllocated,
      this.postnAveragePurchasePrice,
      this.postnCashLeft,
      this.postnAutomated,
      this.postnCashGain,
      this.postnRealizedProfit,
      this.postnCashNeeded,
      this.postnExtraCashGenerated,
      this.postnNumberOfLadders,
      this.postnTickerId,
      this.createdAt,
      this.updatedAt});
  @override
  Data fromJson(Map<String, dynamic> json) {
    postnId = json['postn_id'];
    postnTotalQuantity = json['postn_total_quantity'];
    postnTicker = json['postn_ticker'];
    postnUserId = json['postn_user_id'];
    postnPositionStatus = json['postn_position_status'];
    postnExchange = json['postn_exchange'];
    postnTradingMode = json['postn_trading_mode'];
    postnCashAllocated = json['postn_cash_allocated'];
    postnAveragePurchasePrice = json['postn_average_purchase_price'];
    postnCashLeft = json['postn_cash_left'];
    postnAutomated = json['postn_automated'];
    postnCashGain = json['postn_cash_gain'];
    postnRealizedProfit = json['postn_realized_profit'];
    postnCashNeeded = json['postn_cash_needed'];
    postnExtraCashGenerated = json['postn_extra_cash_generated'];
    postnNumberOfLadders = json['postn_number_of_ladders'];
    postnTickerId = json['postn_ticker_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postn_id'] = this.postnId;
    data['postn_total_quantity'] = this.postnTotalQuantity;
    data['postn_ticker'] = this.postnTicker;
    data['postn_user_id'] = this.postnUserId;
    data['postn_position_status'] = this.postnPositionStatus;
    data['postn_exchange'] = this.postnExchange;
    data['postn_trading_mode'] = this.postnTradingMode;
    data['postn_cash_allocated'] = this.postnCashAllocated;
    data['postn_average_purchase_price'] = this.postnAveragePurchasePrice;
    data['postn_cash_left'] = this.postnCashLeft;
    data['postn_automated'] = this.postnAutomated;
    data['postn_cash_gain'] = this.postnCashGain;
    data['postn_realized_profit'] = this.postnRealizedProfit;
    data['postn_cash_needed'] = this.postnCashNeeded;
    data['postn_extra_cash_generated'] = this.postnExtraCashGenerated;
    data['postn_number_of_ladders'] = this.postnNumberOfLadders;
    data['postn_ticker_id'] = this.postnTickerId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
