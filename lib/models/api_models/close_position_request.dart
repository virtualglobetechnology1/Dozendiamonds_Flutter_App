class ClosePositionRequest {
  String? posId;
  String? posStockName;
  String? posLadName;

  ClosePositionRequest({this.posId, this.posStockName, this.posLadName});

  ClosePositionRequest.fromJson(Map<String, dynamic> json) {
    posId = json['pos_id'];
    posStockName = json['pos_stock_name'];
    posLadName = json['pos_lad_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pos_id'] = this.posId;
    data['pos_stock_name'] = this.posStockName;
    data['pos_lad_name'] = this.posLadName;
    return data;
  }
}
