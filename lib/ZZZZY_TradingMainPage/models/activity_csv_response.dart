import 'package:dozen_diamond/global/models/api_request_response.dart';

class ActivityCsvResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  ActivityCsvResponse({this.msg, this.status});

  @override
  ActivityCsvResponse fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
