class CreateStockOrderListRequest {
  String? orderStockName;
  String? orderLadderName;
  int? orderStockQty;
  double? orderBuyPrice;
  double? orderSellPrice;
  String? orderType;
  double? orderTotalCost;
  double? orderRemaningCash;

  CreateStockOrderListRequest(
      {this.orderStockName,
      this.orderLadderName,
      this.orderStockQty,
      this.orderBuyPrice,
      this.orderSellPrice,
      this.orderType,
      this.orderTotalCost,
      this.orderRemaningCash});

  CreateStockOrderListRequest.fromJson(Map<String, dynamic> json) {
    orderStockName = json['order_stock_name'];
    orderLadderName = json['order_ladder_name'];
    orderStockQty = json['order_stock_qty'];
    orderBuyPrice = json['order_buy_price'];
    orderSellPrice = json['order_sell_price'];
    orderType = json['order_type'];
    orderTotalCost = json['order_total_cost'];
    orderRemaningCash = json['order_remaning_cash'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_stock_name'] = orderStockName;
    data['order_ladder_name'] = orderLadderName;
    data['order_stock_qty'] = orderStockQty;
    data['order_buy_price'] = orderBuyPrice;
    data['order_sell_price'] = orderSellPrice;
    data['order_type'] = orderType;
    data['order_total_cost'] = orderTotalCost;
    data['order_remaning_cash'] = orderRemaningCash;
    return data;
  }
}
