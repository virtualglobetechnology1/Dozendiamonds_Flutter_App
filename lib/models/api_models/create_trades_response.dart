class CreateTradesResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateTradesResponse({this.data, this.status, this.msg});

  CreateTradesResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  int? tradId;
  String? tradStockName;
  String? tradLadderName;
  int? tradStockQty;
  String? tradSymbol;
  int? tradTotalProfit;
  double? tradCurrentPrice;
  int? userId;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.tradId,
      this.tradStockName,
      this.tradLadderName,
      this.tradStockQty,
      this.tradSymbol,
      this.tradTotalProfit,
      this.tradCurrentPrice,
      this.userId,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    tradId = json['trad_id'];
    tradStockName = json['trad_stock_name'];
    tradLadderName = json['trad_ladder_name'];
    tradStockQty = json['trad_stock_qty'];
    tradSymbol = json['trad_symbol'];
    tradTotalProfit = json['trad_total_profit'];
    tradCurrentPrice = json['trad_current_price'];
    userId = json['user_id'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_id'] = tradId;
    data['trad_stock_name'] = tradStockName;
    data['trad_ladder_name'] = tradLadderName;
    data['trad_stock_qty'] = tradStockQty;
    data['trad_symbol'] = tradSymbol;
    data['trad_total_profit'] = tradTotalProfit;
    data['trad_current_price'] = tradCurrentPrice;
    data['user_id'] = userId;
    data['updatedAt'] = updatedAt;
    data['createdAt'] = createdAt;
    return data;
  }
}
