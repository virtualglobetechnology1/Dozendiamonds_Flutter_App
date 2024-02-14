import 'package:dozen_diamond/global/models/api_request_response.dart';

class ActiveLadderListResponse implements ApiRequestResponse {
  List<String>? data;
  bool? status;
  String? msg;

  ActiveLadderListResponse({this.data, this.status, this.msg});

  @override
  ActiveLadderListResponse fromJson(Map<String, dynamic> json) {
    data = json['data'].cast<String>();
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['data'] = this.data;
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}
