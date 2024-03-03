import 'package:dozen_diamond/global/models/api_request_response.dart';

class AllTradeAnalyticsResponse implements ApiRequestResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  AllTradeAnalyticsResponse({this.data, this.status, this.msg});

  @override
  AllTradeAnalyticsResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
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
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? tradeNumber;
  int? bought;
  String? price;
  String? cost;
  String? profit;
  String? purchaseDate;

  Data(
      {this.tradeNumber,
      this.bought,
      this.price,
      this.cost,
      this.profit,
      this.purchaseDate});

  @override
  Data fromJson(Map<String, dynamic> json) {
    tradeNumber = json['trade_number'];
    bought = json['bought'];
    price = json['price'];
    cost = json['cost'];
    profit = json['profit'];
    purchaseDate = json['purchase_date'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trade_number'] = this.tradeNumber;
    data['bought'] = this.bought;
    data['price'] = this.price;
    data['cost'] = this.cost;
    data['profit'] = this.profit;
    data['purchase_date'] = this.purchaseDate;
    return data;
  }
}
