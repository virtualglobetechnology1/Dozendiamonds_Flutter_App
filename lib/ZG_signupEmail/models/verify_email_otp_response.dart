import 'package:dozen_diamond/global/models/api_request_response.dart';

class VerifyEmailOtpResponse implements ApiRequestResponse {
  Data? data;
  bool? status;
  String? msg;

  VerifyEmailOtpResponse({this.data, this.status, this.msg});

  @override
  VerifyEmailOtpResponse fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? regId;
  String? regUsername;
  String? regEmail;
  String? regPassword;
  String? regMobile;
  String? regMpin;
  String? regStatus;
  bool? regMultipleLadderSupport;
  bool? regTradingStatus;
  String? regDatetime;
  String? regToken;
  String? regPassResetToken;
  String? regPassResetTokenExp;
  String? regOtp;
  bool? regEmailVerify;

  Data(
      {this.regId,
      this.regUsername,
      this.regEmail,
      this.regPassword,
      this.regMobile,
      this.regMpin,
      this.regStatus,
      this.regMultipleLadderSupport,
      this.regTradingStatus,
      this.regDatetime,
      this.regToken,
      this.regPassResetToken,
      this.regPassResetTokenExp,
      this.regOtp,
      this.regEmailVerify});

  @override
  Data fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regUsername = json['reg_username'];
    regEmail = json['reg_email'];
    regPassword = json['reg_password'];
    regMobile = json['reg_mobile'];
    regMpin = json['reg_mpin'];
    regStatus = json['reg_status'];
    regMultipleLadderSupport = json['reg_multiple_ladder_support'];
    regTradingStatus = json['reg_trading_status'];
    regDatetime = json['reg_datetime'];
    regToken = json['reg_token'];
    regPassResetToken = json['reg_pass_reset_token'];
    regPassResetTokenExp = json['reg_pass_reset_token_exp'];
    regOtp = json['reg_otp'];
    regEmailVerify = json['reg_email_verify'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reg_id'] = this.regId;
    data['reg_username'] = this.regUsername;
    data['reg_email'] = this.regEmail;
    data['reg_password'] = this.regPassword;
    data['reg_mobile'] = this.regMobile;
    data['reg_mpin'] = this.regMpin;
    data['reg_status'] = this.regStatus;
    data['reg_multiple_ladder_support'] = this.regMultipleLadderSupport;
    data['reg_trading_status'] = this.regTradingStatus;
    data['reg_datetime'] = this.regDatetime;
    data['reg_token'] = this.regToken;
    data['reg_pass_reset_token'] = this.regPassResetToken;
    data['reg_pass_reset_token_exp'] = this.regPassResetTokenExp;
    data['reg_otp'] = this.regOtp;
    data['reg_email_verify'] = this.regEmailVerify;
    return data;
  }
}
