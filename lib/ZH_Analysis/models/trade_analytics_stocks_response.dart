class TradeAnalyticsStocksResponse {
  List<String>? data;
  String? msg;
  bool? status;

  TradeAnalyticsStocksResponse({this.data, this.msg, this.status});

  TradeAnalyticsStocksResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'].cast<String>();
    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['data'] = this.data;
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
