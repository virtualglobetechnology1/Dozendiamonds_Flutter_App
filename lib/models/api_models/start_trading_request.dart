class StartTradingRequest {
  bool? actTradingStatus;

  StartTradingRequest({this.actTradingStatus});

  StartTradingRequest.fromJson(Map<String, dynamic> json) {
    actTradingStatus = json['reg_trading_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_trading_status'] = actTradingStatus;
    return data;
  }
}
