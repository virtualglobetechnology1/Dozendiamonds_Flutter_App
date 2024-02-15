import '../../global/models/api_request_response.dart';

class UserLadderDownloadCsvResponse implements ApiRequestResponse {
  String? msg;
  bool? status;

  UserLadderDownloadCsvResponse({this.msg, this.status});

  @override
  UserLadderDownloadCsvResponse fromJson(Map<String, dynamic> json) {
    return UserLadderDownloadCsvResponse(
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
