import 'package:dozen_diamond/global/models/api_request_response.dart';

class AddRebalanceStockRequest implements ApiRequestResponse {
  String? regId;
  String? rebalanceFrequency;

  AddRebalanceStockRequest({this.regId, this.rebalanceFrequency});

  @override
  AddRebalanceStockRequest fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    rebalanceFrequency = json['rebalanceFrequency'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['rebalanceFrequency'] = rebalanceFrequency;
    return data;
  }
}
