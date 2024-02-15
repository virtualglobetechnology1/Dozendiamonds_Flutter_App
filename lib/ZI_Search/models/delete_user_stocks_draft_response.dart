import '../../global/models/api_request_response.dart';

class DeleteUserStocksDraftResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  Data? data;

  DeleteUserStocksDraftResponse({this.status, this.message, this.data});

  @override
  DeleteUserStocksDraftResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data().fromJson(json['data']) : null;
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  List<String>? ladders;

  Data({this.ladders});

  @override
  Data fromJson(Map<String, dynamic> json) {
    ladders = json['Ladders'].cast<String>();
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Ladders'] = ladders;
    return data;
  }
}
