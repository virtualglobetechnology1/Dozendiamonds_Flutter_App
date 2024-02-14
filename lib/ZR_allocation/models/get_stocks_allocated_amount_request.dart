import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetStocksAllocatedAmountRequest implements ApiRequestResponse {
  String? regId;

  GetStocksAllocatedAmountRequest({this.regId});

  @override
  GetStocksAllocatedAmountRequest fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    return data;
  }
}
