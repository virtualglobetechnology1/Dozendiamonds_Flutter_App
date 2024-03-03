import 'package:dozen_diamond/global/models/api_request_response.dart';

class AnalyticsUnsettledRecentBuyTableRequest implements ApiRequestResponse {
  String? stockName;

  AnalyticsUnsettledRecentBuyTableRequest({this.stockName});

  @override
  AnalyticsUnsettledRecentBuyTableRequest fromJson(Map<String, dynamic> json) {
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
