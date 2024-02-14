import 'package:dozen_diamond/global/models/api_request_response.dart';

class ActivateAllLadderResponse implements ApiRequestResponse {
  bool? status;
  String? msg;

  ActivateAllLadderResponse({this.status, this.msg});

  @override
  ActivateAllLadderResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}
