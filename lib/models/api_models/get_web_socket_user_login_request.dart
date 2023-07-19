class GetWebSocketUserLoginRequest {
  String? stockId;

  GetWebSocketUserLoginRequest({this.stockId});

  GetWebSocketUserLoginRequest.fromJson(Map<String, dynamic> json) {
    stockId = json['stockId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockId'] = stockId;
    return data;
  }
}
