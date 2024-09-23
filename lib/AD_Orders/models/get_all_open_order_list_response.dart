import '../../global/models/api_request_response.dart';

class GetAllOpenOrderListResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  List<Data>? data;

  GetAllOpenOrderListResponse({this.status, this.message, this.data});
  @override
  GetAllOpenOrderListResponse fromJson(Map<String, dynamic> json) {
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
  int? orderId;
  String? orderType;
  String? orderStatus;
  int? orderUserId;
  int? orderPositionId;
  int? orderLadderId;
  int? orderAutomated;
  String? orderOpenPrice;
  String? orderTradingMode;
  int? orderUnits;
  int? orderClosedUnits;
  String? orderCashGain;
  String? orderExecutionPrice;
  String? orderExtraCashGenerated;
  String? orderRealizedProfit;
  String? orderExchange;
  int? orderTickerId;
  String? orderStockName;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.orderId,
      this.orderType,
      this.orderStatus,
      this.orderUserId,
      this.orderPositionId,
      this.orderLadderId,
      this.orderAutomated,
      this.orderOpenPrice,
      this.orderTradingMode,
      this.orderUnits,
      this.orderClosedUnits,
      this.orderCashGain,
      this.orderExecutionPrice,
      this.orderExtraCashGenerated,
      this.orderRealizedProfit,
      this.orderExchange,
      this.orderTickerId,
      this.orderStockName,
      this.createdAt,
      this.updatedAt});
  @override
  Data fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderType = json['order_type'];
    orderStatus = json['order_status'];
    orderUserId = json['order_user_id'];
    orderPositionId = json['order_position_id'];
    orderLadderId = json['order_ladder_id'];
    orderAutomated = json['order_automated'];
    orderOpenPrice = json['order_open_price'];
    orderTradingMode = json['order_trading_mode'];
    orderUnits = json['order_units'];
    orderClosedUnits = json['order_closed_units'];
    orderCashGain = json['order_cash_gain'];
    orderExecutionPrice = json['order_execution_price'];
    orderExtraCashGenerated = json['order_extra_cash_generated'];
    orderRealizedProfit = json['order_realized_profit'];
    orderExchange = json['order_exchange'];
    orderTickerId = json['order_ticker_id'];
    orderStockName = json['order_stock_name'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['order_type'] = this.orderType;
    data['order_status'] = this.orderStatus;
    data['order_user_id'] = this.orderUserId;
    data['order_position_id'] = this.orderPositionId;
    data['order_ladder_id'] = this.orderLadderId;
    data['order_automated'] = this.orderAutomated;
    data['order_open_price'] = this.orderOpenPrice;
    data['order_trading_mode'] = this.orderTradingMode;
    data['order_units'] = this.orderUnits;
    data['order_closed_units'] = this.orderClosedUnits;
    data['order_cash_gain'] = this.orderCashGain;
    data['order_execution_price'] = this.orderExecutionPrice;
    data['order_extra_cash_generated'] = this.orderExtraCashGenerated;
    data['order_realized_profit'] = this.orderRealizedProfit;
    data['order_exchange'] = this.orderExchange;
    data['order_ticker_id'] = this.orderTickerId;
    data['order_stock_name'] = this.orderStockName;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

//intervention
