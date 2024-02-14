import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetTradesResponse implements ApiRequestResponse {
  List<TradesData>? data;
  bool? status;
  String? msg;

  GetTradesResponse({this.data, this.status, this.msg});

  @override
  GetTradesResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <TradesData>[];
      json['data'].forEach((v) {
        data!.add(TradesData.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class TradesData {
  int? tradId;
  int? userId;
  String? tradStockName;
  String? tradLadderName;
  String? tradSymbol;
  int? tradStockQty;
  int? tradTotalProfit;
  double? tradCurrentPrice;
  String? createdAt;
  String? updatedAt;

  TradesData(
      {this.tradId,
      this.userId,
      this.tradStockName,
      this.tradLadderName,
      this.tradSymbol,
      this.tradStockQty,
      this.tradTotalProfit,
      this.tradCurrentPrice,
      this.createdAt,
      this.updatedAt});

  TradesData.fromJson(Map<String, dynamic> json) {
    tradId = json['trad_id'];
    userId = json['user_id'];
    tradStockName = json['trad_stock_name'];
    tradLadderName = json['trad_ladder_name'];
    tradSymbol = json['trad_symbol'];
    tradStockQty = json['trad_stock_qty'];
    tradTotalProfit = json['trad_total_profit'];
    tradCurrentPrice = json['trad_current_price'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trad_id'] = tradId;
    data['user_id'] = userId;
    data['trad_stock_name'] = tradStockName;
    data['trad_ladder_name'] = tradLadderName;
    data['trad_symbol'] = tradSymbol;
    data['trad_stock_qty'] = tradStockQty;
    data['trad_total_profit'] = tradTotalProfit;
    data['trad_current_price'] = tradCurrentPrice;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
