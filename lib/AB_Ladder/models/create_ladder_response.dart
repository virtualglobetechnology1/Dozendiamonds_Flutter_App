import '../../global/models/api_request_response.dart';

class CreateLadderResponse implements ApiRequestResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateLadderResponse({this.data, this.status, this.msg});

  @override
  CreateLadderResponse fromJson(Map<String, dynamic> json) {
    return CreateLadderResponse(
      data: json['data'] != null ? Data().fromJson(json['data']) : null,
      status: json['status'],
      msg: json['msg'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? ladId;

  Data({
    this.ladId,
  });

  @override
  Data fromJson(Map<String, dynamic> json) {
    return Data(
      ladId: json['lad_id'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    return data;
  }
}
