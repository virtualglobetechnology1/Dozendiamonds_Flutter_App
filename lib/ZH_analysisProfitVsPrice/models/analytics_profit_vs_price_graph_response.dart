import 'package:dozen_diamond/global/models/api_request_response.dart';

class AnalyticsProfitVsPriceGraphResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  Success? success;
  List<Data>? data;

  AnalyticsProfitVsPriceGraphResponse(
      {this.status, this.message, this.success, this.data});

  AnalyticsProfitVsPriceGraphResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    success = json['success'] != null
        ? new Success().fromJson(json['success'])
        : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.success != null) {
      data['success'] = this.success!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Success implements ApiRequestResponse {
  String? description;
  String? suggestion;

  Success({this.description, this.suggestion});

  Success fromJson(Map<String, dynamic> json) {
    description = json['description'];
    suggestion = json['suggestion'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['description'] = this.description;
    data['suggestion'] = this.suggestion;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? tradeNumber;
  String? stockName;
  String? price;
  String? type;
  String? createdAt;
  String? remainingCash;
  String? profit;

  Data(
      {this.tradeNumber,
      this.stockName,
      this.price,
      this.type,
      this.createdAt,
      this.remainingCash,
      this.profit});

  Data fromJson(Map<String, dynamic> json) {
    tradeNumber = json['trade_number'];
    stockName = json['stock_name'];
    price = json['price'];
    type = json['type'];
    createdAt = json['createdAt'];
    remainingCash = json['remainingCash'];
    profit = json['profit'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_number'] = this.tradeNumber;
    data['stock_name'] = this.stockName;
    data['price'] = this.price;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    data['remainingCash'] = this.remainingCash;
    data['profit'] = this.profit;
    return data;
  }
}
