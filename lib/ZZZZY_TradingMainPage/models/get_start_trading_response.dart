import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetStartTradingResponse implements ApiRequestResponse {
  Data? data;
  bool? status;
  String? msg;

  GetStartTradingResponse({this.data, this.status, this.msg});

  @override
  GetStartTradingResponse fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data().fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
    return this;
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
  bool? regTradingStatus;

  Data({this.regTradingStatus});

  @override
  Data fromJson(Map<String, dynamic> json) {
    regTradingStatus = json['reg_trading_status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_trading_status'] = regTradingStatus;
    return data;
  }
}
