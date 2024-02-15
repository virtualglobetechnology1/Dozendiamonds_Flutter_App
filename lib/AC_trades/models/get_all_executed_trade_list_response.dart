import '../../global/models/api_request_response.dart';

class GetAllExecutedTradeListResponse implements ApiRequestResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetAllExecutedTradeListResponse({this.data, this.status, this.msg});

  @override
  GetAllExecutedTradeListResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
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
  String? createdAt;
  String? updatedAt;
  String? stockCurrentPrice;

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
      this.createdAt,
      this.updatedAt,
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
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    stockCurrentPrice = json['stock_current_price'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['stock_current_price'] = this.stockCurrentPrice;
    return data;
  }
}
