import '../../global/models/api_request_response.dart';

class GetUserStockDraftRequest implements ApiRequestResponse {
  String? regId;

  GetUserStockDraftRequest({this.regId});

  @override
  GetUserStockDraftRequest fromJson(Map<String, dynamic> json) {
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
