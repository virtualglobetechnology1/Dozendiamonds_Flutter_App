class SimulateStockRequest {
  String? stockId;
  bool? increment;

  SimulateStockRequest({this.stockId, this.increment});

  SimulateStockRequest.fromJson(Map<String, dynamic> json) {
    stockId = json['stockId'];
    increment = json['increment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockId'] = stockId;
    data['increment'] = increment;
    return data;
  }
}
