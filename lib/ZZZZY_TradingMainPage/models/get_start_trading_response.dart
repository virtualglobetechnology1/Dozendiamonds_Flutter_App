class GetStartTradingResponse {
  Data? data;
  bool? status;
  String? msg;

  GetStartTradingResponse({this.data, this.status, this.msg});

  GetStartTradingResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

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

class Data {
  bool? regTradingStatus;

  Data({this.regTradingStatus});

  Data.fromJson(Map<String, dynamic> json) {
    regTradingStatus = json['reg_trading_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_trading_status'] = regTradingStatus;
    return data;
  }
}
