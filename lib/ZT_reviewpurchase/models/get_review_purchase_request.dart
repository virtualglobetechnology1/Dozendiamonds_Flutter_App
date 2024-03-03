import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetReviewPurchaseRequest implements ApiRequestResponse {
  int? regId;

  GetReviewPurchaseRequest({this.regId});

  @override
  GetReviewPurchaseRequest fromJson(Map<String, dynamic> json) {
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
