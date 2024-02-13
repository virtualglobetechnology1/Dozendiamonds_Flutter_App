class AnalyticsUnsettledRecentBuyTableRequest {
  String? stockName;

  AnalyticsUnsettledRecentBuyTableRequest({this.stockName});

  AnalyticsUnsettledRecentBuyTableRequest.fromJson(Map<String, dynamic> json) {
    stockName = json['stock_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_name'] = this.stockName;
    return data;
  }
}
