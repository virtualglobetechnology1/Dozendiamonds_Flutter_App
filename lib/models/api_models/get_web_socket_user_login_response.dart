class GetWebSocketUserLoginResponse {
  String? stockId;
  double? currentPrice;
  int? stepSize;
  bool? simulate;

  GetWebSocketUserLoginResponse(
      {this.stockId, this.currentPrice, this.stepSize, this.simulate});

  GetWebSocketUserLoginResponse.fromJson(Map<String, dynamic> json) {
    stockId = json['stockId'];
    currentPrice = json['currentPrice'];
    stepSize = json['stepSize'];
    simulate = json['simulate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockId'] = stockId;
    data['currentPrice'] = currentPrice;
    data['stepSize'] = stepSize;
    data['simulate'] = simulate;
    return data;
  }
}
