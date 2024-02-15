import '../../global/models/api_request_response.dart';

class GetPositionByIdResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  GetPositionByIdResponse({this.msg, this.status});

  @override
  GetPositionByIdResponse fromJson(Map<String, dynamic> json) {
    return GetPositionByIdResponse(
      msg: json['msg'],
      status: json['status'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
