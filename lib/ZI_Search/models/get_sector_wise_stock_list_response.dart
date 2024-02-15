import '../../global/models/api_request_response.dart';

class GetSectorWiseStockListResponse implements ApiRequestResponse {
  int? secId;
  bool? error;
  String? secName;
  String? name;
  String? message;
  String? expiredAt;

  GetSectorWiseStockListResponse({
    this.secId,
    this.secName,
    this.name,
    this.message,
    this.error,
    this.expiredAt,
  });

  @override
  GetSectorWiseStockListResponse fromJson(Map<String, dynamic> json) {
    error = json['error'];
    name = json['name'];
    message = json['message'];
    expiredAt = json['expiredAt'];
    secId = json['sec_id'];
    secName = json['sec_name'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sec_id'] = secId;
    data['error'] = error;
    data['sec_name'] = secName;
    data['name'] = name;
    data['message'] = message;
    data['expiredAt'] = expiredAt;
    return data;
  }
}
