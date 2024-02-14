import 'package:dozen_diamond/global/models/api_request_response.dart';

class SimulateStockRequest implements ApiRequestResponse {
  String? stockId;
  bool? increment;

  SimulateStockRequest({this.stockId, this.increment});

  @override
  SimulateStockRequest fromJson(Map<String, dynamic> json) {
    stockId = json['stockId'];
    increment = json['increment'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockId'] = stockId;
    data['increment'] = increment;
    return data;
  }
}
