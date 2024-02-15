import '../../global/models/api_request_response.dart';

class ClosePositionResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  ClosePositionResponse({this.msg, this.status});

  @override
  ClosePositionResponse fromJson(Map<String, dynamic> json) {
    return ClosePositionResponse(
      msg: json['msg'],
      status: json['status'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
