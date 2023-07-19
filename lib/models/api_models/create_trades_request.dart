class CreateTradesRequest {
  String? tradStockName;
  String? tradLadderName;
  int? tradStockQty;
  String? tradSymbol;
  int? tradTotalProfit;
  double? tradCurrentPrice;

  CreateTradesRequest(
      {this.tradStockName,
      this.tradLadderName,
      this.tradStockQty,
      this.tradSymbol,
      this.tradTotalProfit,
      this.tradCurrentPrice});

  CreateTradesRequest.fromJson(Map<String, dynamic> json) {
    tradStockName = json['trad_stock_name'];
    tradLadderName = json['trad_ladder_name'];
    tradStockQty = json['trad_stock_qty'];
    tradSymbol = json['trad_symbol'];
    tradTotalProfit = json['trad_total_profit'];
    tradCurrentPrice = json['trad_current_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_stock_name'] = tradStockName;
    data['trad_ladder_name'] = tradLadderName;
    data['trad_stock_qty'] = tradStockQty;
    data['trad_symbol'] = tradSymbol;
    data['trad_total_profit'] = tradTotalProfit;
    data['trad_current_price'] = tradCurrentPrice;
    return data;
  }
}
