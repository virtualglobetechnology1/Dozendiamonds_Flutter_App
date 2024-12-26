import 'package:dozen_diamond/global/models/api_request_response.dart';

class GenericSocketResponse implements ApiRequestResponse {
  bool? isBlocked;

  GenericSocketResponse({this.isBlocked});

  GenericSocketResponse fromJson(Map<String, dynamic> json) {
    isBlocked = json['isBlocked'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isBlocked'] = this.isBlocked;
    return data;
  }
}
