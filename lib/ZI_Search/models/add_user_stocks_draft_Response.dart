import '../../global/models/api_request_response.dart';

class AddUserStocksDraftResponse implements ApiRequestResponse {
  String? message;
  bool? status;
  Error? error;

  AddUserStocksDraftResponse({this.message, this.status, this.error});
  @override
  AddUserStocksDraftResponse fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    error = json['error'] != null ? new Error().fromJson(json['error']) : null;
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.error != null) {
      data['error'] = this.error!.toJson();
    }
    return data;
  }
}

class Error implements ApiRequestResponse {
  String? description;
  String? suggestion;

  Error({this.description, this.suggestion});
  @override
  Error fromJson(Map<String, dynamic> json) {
    description = json['description'];
    suggestion = json['suggestion'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['description'] = this.description;
    data['suggestion'] = this.suggestion;
    return data;
  }
}
