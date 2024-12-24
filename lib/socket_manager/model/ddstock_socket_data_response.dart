import 'package:dozen_diamond/global/models/api_request_response.dart';

class DdStockSocketDataResponse implements ApiRequestResponse {
  List<DdStock>? ddStock;

  DdStockSocketDataResponse({this.ddStock});

  DdStockSocketDataResponse fromJson(Map<String, dynamic> json) {
    if (json['ddStock'] != null) {
      ddStock = <DdStock>[];
      json['ddStock'].forEach((v) {
        ddStock!.add(new DdStock().fromJson(v));
      });
    }
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ddStock != null) {
      data['ddStock'] = this.ddStock!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DdStock implements ApiRequestResponse {
  String? updatedAt;
  String? createdAt;
  int? ddStockId;
  int? tickerId;
  String? tickerName;
  String? tickerPrice;
  String? tickerExchange;

  DdStock(
      {this.updatedAt,
      this.createdAt,
      this.ddStockId,
      this.tickerId,
      this.tickerName,
      this.tickerPrice,
      this.tickerExchange});

  DdStock fromJson(Map<String, dynamic> json) {
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    ddStockId = json['dd_stock_id'];
    tickerId = json['ticker_id'];
    tickerName = json['ticker_name'];
    tickerPrice = json['ticker_price'];
    tickerExchange = json['ticker_exchange'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['dd_stock_id'] = this.ddStockId;
    data['ticker_id'] = this.tickerId;
    data['ticker_name'] = this.tickerName;
    data['ticker_price'] = this.tickerPrice;
    data['ticker_exchange'] = this.tickerExchange;
    return data;
  }
}
