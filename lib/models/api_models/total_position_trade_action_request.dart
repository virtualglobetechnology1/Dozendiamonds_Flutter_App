class TotalPositionTradeActionRequest {
  int? tradeId;
  String? tradeOrderPrice;
  int? tradeUnit;
  String? tradeType;

  TotalPositionTradeActionRequest(
      {this.tradeId, this.tradeOrderPrice, this.tradeUnit, this.tradeType});

  TotalPositionTradeActionRequest.fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    tradeOrderPrice = json['trade_order_price'];
    tradeUnit = json['trade_unit'];
    tradeType = json['trade_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['trade_order_price'] = this.tradeOrderPrice;
    data['trade_unit'] = this.tradeUnit;
    data['trade_type'] = this.tradeType;
    return data;
  }
}
