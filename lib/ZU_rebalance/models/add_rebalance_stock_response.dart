import 'package:dozen_diamond/global/models/api_request_response.dart';

class AddRebalanceStockResponse implements ApiRequestResponse {
  bool? error;
  String? message;

  AddRebalanceStockResponse({this.error, this.message});

  @override
  AddRebalanceStockResponse fromJson(Map<String, dynamic> json) {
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
