import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetUserRemainingAmountResponse implements ApiRequestResponse {
  bool? error;
  int? data;

  GetUserRemainingAmountResponse({this.error, this.data});

  @override
  GetUserRemainingAmountResponse fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['data'] = this.data;
    return data;
  }
}
