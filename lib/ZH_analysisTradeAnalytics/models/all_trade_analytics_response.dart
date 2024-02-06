class AllTradeAnalyticsResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  AllTradeAnalyticsResponse({this.data, this.status, this.msg});

  AllTradeAnalyticsResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class Data {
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

  Data.fromJson(Map<String, dynamic> json) {
    tradeNumber = json['trade_number'];
    bought = json['bought'];
    price = json['price'];
    cost = json['cost'];
    profit = json['profit'];
    purchaseDate = json['purchase_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_number'] = this.tradeNumber;
    data['bought'] = this.bought;
    data['price'] = this.price;
    data['cost'] = this.cost;
    data['profit'] = this.profit;
    data['purchase_date'] = this.purchaseDate;
    return data;
  }
}
