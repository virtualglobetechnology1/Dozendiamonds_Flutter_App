import 'package:dozen_diamond/global/models/api_request_response.dart';

class TradeAnalyticsStocksResponse implements ApiRequestResponse {
  List<String>? data;
  String? msg;
  bool? status;

  TradeAnalyticsStocksResponse({this.data, this.msg, this.status});

  @override
  TradeAnalyticsStocksResponse fromJson(Map<String, dynamic> json) {
    data = json['data']?.cast<String>();
    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
