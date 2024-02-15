import '../../global/models/api_request_response.dart';

class GetUpdatedLadderStatusResponse implements ApiRequestResponse {
  List<int>? data;
  bool? status;
  String? msg;

  GetUpdatedLadderStatusResponse({this.data, this.status, this.msg});

  @override
  GetUpdatedLadderStatusResponse fromJson(Map<String, dynamic> json) {
    return GetUpdatedLadderStatusResponse(
      data: json['data'] is List ? json['data'].cast<int>() : null,
      status: json['status'],
      msg: json['msg'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}
