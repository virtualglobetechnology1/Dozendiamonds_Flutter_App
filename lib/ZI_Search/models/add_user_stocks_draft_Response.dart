import '../../global/models/api_request_response.dart';

class AddUserStocksDraftResponse implements ApiRequestResponse {
  bool? error;
  String? message;

  AddUserStocksDraftResponse({this.error, this.message});

  @override
  AddUserStocksDraftResponse fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['message'] = message;
    return data;
  }
}
