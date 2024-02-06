class ReplicateTradeRequest {
  int? tradeId;
  String? tradeExePrice;
  int? tradeUnit;

  ReplicateTradeRequest({this.tradeId, this.tradeExePrice, this.tradeUnit});

  ReplicateTradeRequest.fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    tradeExePrice = json['trade_exe_price'];
    tradeUnit = json['trade_unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['trade_exe_price'] = this.tradeExePrice;
    data['trade_unit'] = this.tradeUnit;
    return data;
  }
}
