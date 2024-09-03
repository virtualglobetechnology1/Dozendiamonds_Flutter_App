import 'package:dozen_diamond/global/models/api_request_response.dart';

class DeleteStockFromSelectedStockListRequest implements ApiRequestResponse {
  int? stockId;

  DeleteStockFromSelectedStockListRequest({this.stockId});

  @override
  DeleteStockFromSelectedStockListRequest fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_id'] = this.stockId;
    return data;
  }
}
