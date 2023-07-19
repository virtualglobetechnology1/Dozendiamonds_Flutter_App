class GetUserAccountDetailsResponse {
  Data? data;
  String? msg;
  bool? status;

  GetUserAccountDetailsResponse({this.data, this.msg, this.status});

  GetUserAccountDetailsResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? usrAccuntId;
  String? usrAccuntNva;
  String? usrAccuntTca;
  String? usrAccuntUnrealizedPOrL;
  String? usrAccuntRealizedPOrL;
  String? usrAccuntBalance;
  String? usrAccuntPositionValue;
  String? usrAccuntTrade;
  String? usrAccuntOrders;
  int? userId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.usrAccuntId,
      this.usrAccuntNva,
      this.usrAccuntTca,
      this.usrAccuntUnrealizedPOrL,
      this.usrAccuntRealizedPOrL,
      this.usrAccuntBalance,
      this.usrAccuntPositionValue,
      this.usrAccuntTrade,
      this.usrAccuntOrders,
      this.userId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    usrAccuntId = json['usr_accunt_id'];
    usrAccuntNva = json['usr_accunt_nva'];
    usrAccuntTca = json['usr_accunt_tca'];
    usrAccuntUnrealizedPOrL = json['usr_accunt_unrealized_p_or_l'];
    usrAccuntRealizedPOrL = json['usr_accunt_realized_p_or_l'];
    usrAccuntBalance = json['usr_accunt_balance'];
    usrAccuntPositionValue = json['usr_accunt_position_value'];
    usrAccuntTrade = json['usr_accunt_trade'];
    usrAccuntOrders = json['usr_accunt_orders'];
    userId = json['user_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['usr_accunt_id'] = this.usrAccuntId;
    data['usr_accunt_nva'] = this.usrAccuntNva;
    data['usr_accunt_tca'] = this.usrAccuntTca;
    data['usr_accunt_unrealized_p_or_l'] = this.usrAccuntUnrealizedPOrL;
    data['usr_accunt_realized_p_or_l'] = this.usrAccuntRealizedPOrL;
    data['usr_accunt_balance'] = this.usrAccuntBalance;
    data['usr_accunt_position_value'] = this.usrAccuntPositionValue;
    data['usr_accunt_trade'] = this.usrAccuntTrade;
    data['usr_accunt_orders'] = this.usrAccuntOrders;
    data['user_id'] = this.userId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
