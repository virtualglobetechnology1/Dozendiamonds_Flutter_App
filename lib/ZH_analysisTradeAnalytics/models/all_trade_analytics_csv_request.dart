class AllTradeAnalyticsCsvRequest {
  String? stockName;
  int? month;

  AllTradeAnalyticsCsvRequest({this.stockName, this.month});

  AllTradeAnalyticsCsvRequest.fromJson(Map<String, dynamic> json) {
    stockName = json['stock_name'];
    month = json['month'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_name'] = this.stockName;
    data['month'] = this.month;
    return data;
  }
}
