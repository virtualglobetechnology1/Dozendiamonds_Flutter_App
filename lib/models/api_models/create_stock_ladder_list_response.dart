class CreateStockOrderListResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateStockOrderListResponse({this.data, this.status, this.msg});

  CreateStockOrderListResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  int? orderId;
  String? orderStockName;
  String? orderLadderName;
  int? orderStockQty;
  double? orderBuyPrice;
  double? orderSellPrice;
  String? orderType;
  double? orderTotalCost;
  double? orderRemaningCash;
  int? userId;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.orderId,
      this.orderStockName,
      this.orderLadderName,
      this.orderStockQty,
      this.orderBuyPrice,
      this.orderSellPrice,
      this.orderType,
      this.orderTotalCost,
      this.orderRemaningCash,
      this.userId,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderStockName = json['order_stock_name'];
    orderLadderName = json['order_ladder_name'];
    orderStockQty = json['order_stock_qty'];
    orderBuyPrice = double.tryParse(json['order_buy_price'].toString()) ?? 0.0;
    orderSellPrice =
        double.tryParse(json['order_sell_price'].toString()) ?? 0.0;
    orderType = json['order_type'];
    orderTotalCost =
        double.tryParse(json['order_total_cost'].toString()) ?? 0.0;
    orderRemaningCash =
        double.tryParse(json['order_remaning_cash'].toString()) ?? 0.0;
    userId = json['user_id'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['order_stock_name'] = orderStockName;
    data['order_ladder_name'] = orderLadderName;
    data['order_stock_qty'] = orderStockQty;
    data['order_buy_price'] = orderBuyPrice;
    data['order_sell_price'] = orderSellPrice;
    data['order_type'] = orderType;
    data['order_total_cost'] = orderTotalCost;
    data['order_remaning_cash'] = orderRemaningCash;
    data['user_id'] = userId;
    data['updatedAt'] = updatedAt;
    data['createdAt'] = createdAt;
    return data;
  }
}
