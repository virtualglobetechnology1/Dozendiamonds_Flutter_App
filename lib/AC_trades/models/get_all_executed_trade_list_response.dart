import '../../global/models/api_request_response.dart';

class GetAllExecutedTradeListResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  List<Data>? data;

  GetAllExecutedTradeListResponse({this.status, this.message, this.data});
  @override
  GetAllExecutedTradeListResponse fromJson(Map<String, dynamic> json) {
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
  int? tradeUnit;
  String? tradeStockName;
  String? tradeLadderName;
  int? userId;
  String? tradeExePrice;
  String? tradeType;
  int? tradeDelete;
  int? tradeStatus;
  String? tradeRupeeAway;
  String? tradeTicketNum;
  bool? isReplicatedTrade;
  int? ladId;
  Null orderId;
  String? status;
  String? securityCode;
  String? createdAt;
  String? updatedAt;
  String? stockCurrentPrice;
  String? tradeBuyCost;

  Data(
      {this.tradeId,
      this.tradeUnit,
      this.tradeStockName,
      this.tradeLadderName,
      this.userId,
      this.tradeExePrice,
      this.tradeType,
      this.tradeDelete,
      this.tradeStatus,
      this.tradeRupeeAway,
      this.tradeTicketNum,
      this.isReplicatedTrade,
      this.ladId,
      this.orderId,
      this.status,
      this.securityCode,
      this.createdAt,
      this.updatedAt,
      this.tradeBuyCost,
      this.stockCurrentPrice});
  @override
  Data fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    tradeUnit = json['trade_unit'];
    tradeStockName = json['trade_stock_name'];
    tradeLadderName = json['trade_ladder_name'];
    userId = json['user_id'];
    tradeExePrice = json['trade_exe_price'];
    tradeType = json['trade_type'];
    tradeDelete = json['trade_delete'];
    tradeStatus = json['trade_status'];
    tradeRupeeAway = json['trade_rupee_away'];
    tradeTicketNum = json['trade_ticket_num'];
    isReplicatedTrade = json['is_replicated_trade'];
    ladId = json['lad_id'];
    orderId = json['order_id'];
    status = json['status'];
    securityCode = json['security_code'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    stockCurrentPrice = json['stock_current_price'];
    tradeBuyCost = json['trade_buy_cost'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['trade_unit'] = this.tradeUnit;
    data['trade_stock_name'] = this.tradeStockName;
    data['trade_ladder_name'] = this.tradeLadderName;
    data['user_id'] = this.userId;
    data['trade_exe_price'] = this.tradeExePrice;
    data['trade_type'] = this.tradeType;
    data['trade_delete'] = this.tradeDelete;
    data['trade_status'] = this.tradeStatus;
    data['trade_rupee_away'] = this.tradeRupeeAway;
    data['trade_ticket_num'] = this.tradeTicketNum;
    data['is_replicated_trade'] = this.isReplicatedTrade;
    data['lad_id'] = this.ladId;
    data['order_id'] = this.orderId;
    data['status'] = this.status;
    data['security_code'] = this.securityCode;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['stock_current_price'] = this.stockCurrentPrice;
    data['trade_buy_cost'] = this.tradeBuyCost;
    return data;
  }
}
