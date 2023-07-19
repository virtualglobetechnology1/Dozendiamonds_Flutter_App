class AddUserStocksDraftRequest {
  String? regId;
  List<int>? stockList;

  AddUserStocksDraftRequest({this.regId, this.stockList});

  AddUserStocksDraftRequest.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    stockList = json['stockList'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['stockList'] = stockList;
    return data;
  }
}
