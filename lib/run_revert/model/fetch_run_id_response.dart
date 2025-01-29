import 'package:dozen_diamond/global/models/api_request_response.dart';

class FetchRunIdResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  Data? data;

  FetchRunIdResponse({this.status, this.message, this.data});

  FetchRunIdResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  List<int>? recentRun;

  Data({this.recentRun});

  Data fromJson(Map<String, dynamic> json) {
    recentRun = json['recent_run'].cast<int>();
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['recent_run'] = this.recentRun;
    return data;
  }
}
