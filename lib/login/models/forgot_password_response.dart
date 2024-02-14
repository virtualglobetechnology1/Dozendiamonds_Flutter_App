import '../../global/models/api_request_response.dart';

class ForgotPasswordResponse implements ApiRequestResponse {
  bool? status;
  String? msg;

  ForgotPasswordResponse({this.status, this.msg});

  @override
  ForgotPasswordResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}
