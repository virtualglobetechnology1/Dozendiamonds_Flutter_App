import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetRebalanceStockDraftRequest implements ApiRequestResponse {
  String? regId;

  GetRebalanceStockDraftRequest({this.regId});

  @override
  GetRebalanceStockDraftRequest fromJson(Map<String, dynamic> json) {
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
