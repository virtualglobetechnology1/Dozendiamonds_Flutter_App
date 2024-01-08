class GetAllPositionResponse {
  bool? status;
  String? msg;
  List<Data>? data;

  GetAllPositionResponse({this.status, this.msg, this.data});

  GetAllPositionResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? posId;
  int? posTotalBuyQty;
  String? posStockName;
  String? posLadName;
  int? userId;
  String? posStatus;
  int? ladId;
  String? createdAt;
  String? updatedAt;
  String? posTtlPL;
  String? totalReturn;
  String? averagePurchaseCost;
  String? currentPrice;

  Data(
      {this.posId,
      this.posTotalBuyQty,
      this.posStockName,
      this.posLadName,
      this.userId,
      this.posStatus,
      this.ladId,
      this.createdAt,
      this.updatedAt,
      this.posTtlPL,
      this.totalReturn,
      this.averagePurchaseCost,
      this.currentPrice});

  Data.fromJson(Map<String, dynamic> json) {
    posId = json['pos_id'];
    posTotalBuyQty = json['pos_total_buy_qty'];
    posStockName = json['pos_stock_name'];
    posLadName = json['pos_lad_name'];
    userId = json['user_id'];
    posStatus = json['pos_status'];
    ladId = json['lad_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    posTtlPL = json['pos_ttl_p_l'];
    totalReturn = json['total_return'];
    averagePurchaseCost = json['average_purchase_cost'];
    currentPrice = json['current_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pos_id'] = this.posId;
    data['pos_total_buy_qty'] = this.posTotalBuyQty;
    data['pos_stock_name'] = this.posStockName;
    data['pos_lad_name'] = this.posLadName;
    data['user_id'] = this.userId;
    data['pos_status'] = this.posStatus;
    data['lad_id'] = this.ladId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['pos_ttl_p_l'] = this.posTtlPL;
    data['total_return'] = this.totalReturn;
    data['average_purchase_cost'] = this.averagePurchaseCost;
    data['current_price'] = this.currentPrice;
    return data;
  }
}
