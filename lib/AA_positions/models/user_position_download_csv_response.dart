import '../../global/models/api_request_response.dart';

class UserPositionDownloadCsvResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  UserPositionDownloadCsvResponse({this.msg, this.status});

  @override
  UserPositionDownloadCsvResponse fromJson(Map<String, dynamic> json) {
    return UserPositionDownloadCsvResponse(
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
