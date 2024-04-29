import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetValidateMpinResponse implements ApiRequestResponse {
  bool? status;
  List<Data>? data;
  String? message;

  GetValidateMpinResponse({this.status, this.data, this.message});

  @override
  GetValidateMpinResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data().fromJson(v));
      });
    }
    message = json['message'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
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
  String? regDatetime;
  String? regToken;

  Data({
    this.regId,
    this.regUsername,
    this.regEmail,
    this.regPassword,
    this.regMobile,
    this.regMpin,
    this.regStatus,
    this.regDatetime,
    this.regToken,
  });

  @override
  Data fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regUsername = json['reg_username'];
    regEmail = json['reg_email'];
    regPassword = json['reg_password'];
    regMobile = json['reg_mobile'];
    regMpin = json['reg_mpin'];
    regStatus = json['reg_status'];
    regDatetime = json['reg_datetime'];
    regToken = json['reg_token'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['reg_username'] = regUsername;
    data['reg_email'] = regEmail;
    data['reg_password'] = regPassword;
    data['reg_mobile'] = regMobile;
    data['reg_mpin'] = regMpin;
    data['reg_status'] = regStatus;
    data['reg_datetime'] = regDatetime;
    data['reg_token'] = regToken;
    return data;
  }
}
