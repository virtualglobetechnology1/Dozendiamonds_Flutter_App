import 'package:dozen_diamond/global/models/api_request_response.dart';

class UnsettledRecentBuyCsvRequest implements ApiRequestResponse {
  String? stockName;

  UnsettledRecentBuyCsvRequest({this.stockName});

  @override
  UnsettledRecentBuyCsvRequest fromJson(Map<String, dynamic> json) {
    stockName = json['stock_name'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stock_name'] = this.stockName;
    return data;
  }
}
