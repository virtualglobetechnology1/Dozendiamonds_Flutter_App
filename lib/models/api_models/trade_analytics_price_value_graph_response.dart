class TradeAnalyticsPriceValueGraphResponse {
  List<Data>? data;
  String? msg;
  bool? status;

  TradeAnalyticsPriceValueGraphResponse({this.data, this.msg, this.status});

  TradeAnalyticsPriceValueGraphResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? price;
  String? type;
  String? createdAt;
  String? remainingCash;
  String? profit;

  Data(
      {this.price, this.type, this.createdAt, this.remainingCash, this.profit});

  Data.fromJson(Map<String, dynamic> json) {
    price = json['price'];
    type = json['type'];
    createdAt = json['createdAt'];
    remainingCash = json['remainingCash'];
    profit = json['profit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['price'] = this.price;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    data['remainingCash'] = this.remainingCash;
    data['profit'] = this.profit;
    return data;
  }
}
