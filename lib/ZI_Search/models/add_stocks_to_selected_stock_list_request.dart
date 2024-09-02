import '../../global/models/api_request_response.dart';

class AddStocksToSelectedStockListRequest implements ApiRequestResponse {
  String? regId;
  List<int>? stockList;

  AddStocksToSelectedStockListRequest({this.regId, this.stockList});

  @override
  AddStocksToSelectedStockListRequest fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    stockList = json['stockList'].cast<int>();
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['stockList'] = stockList;
    return data;
  }
}
