

import '../../global/models/api_request_response.dart';

class AddStocksToSelectedStockListRequest implements ApiRequestResponse {
  List<int>? stockList;

  AddStocksToSelectedStockListRequest({this.stockList});

  @override
  AddStocksToSelectedStockListRequest fromJson(Map<String, dynamic> json) {
    stockList = json['stockList'].cast<int>();
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockList'] = stockList;
    return data;
  }
}
