import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetUserAccountDetailsResponse implements ApiRequestResponse {
  bool? status;
  String? message;
  Data? data;

  GetUserAccountDetailsResponse({this.status, this.message, this.data});
  @override
  GetUserAccountDetailsResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    return this;
  }

  @override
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
  int? usrAccuntId;
  String? usrAccuntNva;
  String? usrAccuntTca;
  String? usrAccuntUnrealizedPOrL;
  String? usrAccuntRealizedPOrL;
  String? usrAccuntBalance;
  String? usrAccuntPositionValue;
  int? usrAccuntTrade;
  int? usrAccuntOrders;
  int? userId;
  String? usrAccuntCashAvailable;
  String? userAccntOpenTradeGain;
  String? userAccntDeposite;
  String? createdAt;
  String? updatedAt;
  int? userAccntNumOfTickers;
  int? userAccntActiveLadders;
  int? userAccntInactiveLadders;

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
      this.usrAccuntCashAvailable,
      this.userAccntOpenTradeGain,
      this.userAccntDeposite,
      this.createdAt,
      this.updatedAt,
      this.userAccntNumOfTickers,
      this.userAccntActiveLadders,
      this.userAccntInactiveLadders});
  @override
  Data fromJson(Map<String, dynamic> json) {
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
    usrAccuntCashAvailable = json['usr_accunt_cash_available'];
    userAccntOpenTradeGain = json['user_accnt_open_trade_gain'];
    userAccntDeposite = json['user_accnt_deposite'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userAccntNumOfTickers = json['user_accnt_num_of_tickers'];
    userAccntActiveLadders = json['user_accnt_active_ladders'];
    userAccntInactiveLadders = json['user_accnt_inactive_ladders'];
    return this;
  }

  @override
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
    data['usr_accunt_cash_available'] = this.usrAccuntCashAvailable;
    data['user_accnt_open_trade_gain'] = this.userAccntOpenTradeGain;
    data['user_accnt_deposite'] = this.userAccntDeposite;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['user_accnt_num_of_tickers'] = this.userAccntNumOfTickers;
    data['user_accnt_active_ladders'] = this.userAccntActiveLadders;
    data['user_accnt_inactive_ladders'] = this.userAccntInactiveLadders;
    return data;
  }
}
