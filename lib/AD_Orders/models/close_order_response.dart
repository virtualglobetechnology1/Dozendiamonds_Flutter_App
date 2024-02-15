import '../../global/models/api_request_response.dart';

class CloseOrderResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  CloseOrderResponse({this.msg, this.status});

  @override
  CloseOrderResponse fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
