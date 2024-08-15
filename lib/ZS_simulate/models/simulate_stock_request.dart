import 'package:dozen_diamond/global/models/api_request_response.dart';

class SimulateStockRequest implements ApiRequestResponse {
  String? stockId;
  double? simulatePriceByStepSizeMultiple;

  SimulateStockRequest({this.stockId, this.simulatePriceByStepSizeMultiple});

  @override
  SimulateStockRequest fromJson(Map<String, dynamic> json) {
    stockId = json['stockId'];
    simulatePriceByStepSizeMultiple = json['simulatePriceByStepSizeMultiple'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stockId'] = stockId;
    data['simulatePriceByStepSizeMultiple'] = simulatePriceByStepSizeMultiple;
    return data;
  }
}
