class ExtraCashVsPriceDataResponse {
  bool? status;
  String? message;
  List<Data>? data;

  ExtraCashVsPriceDataResponse({this.status, this.message, this.data});

  ExtraCashVsPriceDataResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  double? priceOfStock;
  double? extraCash;
  String? type;

  Data({this.priceOfStock, this.extraCash, this.type});

  Data.fromJson(Map<String, dynamic> json) {
    priceOfStock = json['price_of_stock'].toDouble();
    extraCash = json['extra_cash'].toDouble();
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['price_of_stock'] = this.priceOfStock;
    data['extra_cash'] = this.extraCash;
    data['type'] = this.type;
    return data;
  }
}