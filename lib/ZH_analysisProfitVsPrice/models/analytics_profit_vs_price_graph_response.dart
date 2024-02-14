import 'package:dozen_diamond/global/models/api_request_response.dart';

class AnalyticsProfitVsPriceGraphResponse implements ApiRequestResponse {
  List<Data>? data;
  String? msg;
  bool? status;

  AnalyticsProfitVsPriceGraphResponse({this.data, this.msg, this.status});

  @override
  AnalyticsProfitVsPriceGraphResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}

class Data implements ApiRequestResponse {
  String? price;
  String? type;
  String? createdAt;
  String? remainingCash;
  String? profit;

  Data(
      {this.price, this.type, this.createdAt, this.remainingCash, this.profit});

  @override
  Data fromJson(Map<String, dynamic> json) {
    price = json['price'];
    type = json['type'];
    createdAt = json['createdAt'];
    remainingCash = json['remainingCash'];
    profit = json['profit'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['price'] = this.price;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    data['remainingCash'] = this.remainingCash;
    data['profit'] = this.profit;
    return data;
  }
}
