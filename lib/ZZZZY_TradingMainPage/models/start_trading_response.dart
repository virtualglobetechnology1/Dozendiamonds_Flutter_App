import 'package:dozen_diamond/global/models/api_request_response.dart';

class StartTradingResponse implements ApiRequestResponse {
  List<int>? data;
  String? msg;
  bool? status;

  StartTradingResponse({this.data, this.msg, this.status});

  @override
  StartTradingResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = json['data'].cast<int>();
    }

    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['msg'] = msg;
    data['status'] = status;
    return data;
  }
}
