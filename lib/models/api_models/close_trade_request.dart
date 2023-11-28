class CloseTradeRequest {
  int? tradeId;
  bool? repurchaseAfterSale;

  CloseTradeRequest({this.tradeId, this.repurchaseAfterSale});

  CloseTradeRequest.fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    repurchaseAfterSale = json['repurchase_after_sale'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['repurchase_after_sale'] = this.repurchaseAfterSale;
    return data;
  }
}
