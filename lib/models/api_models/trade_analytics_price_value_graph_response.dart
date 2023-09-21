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
  String? stockValue;
  String? price;
  String? type;
  String? createdAt;

  Data({this.stockValue, this.price, this.type, this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    stockValue = json['stockValue'];
    price = json['price'];
    type = json['type'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stockValue'] = this.stockValue;
    data['price'] = this.price;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
