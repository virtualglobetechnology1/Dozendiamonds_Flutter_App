class GetValidateMpinResponse {
  bool? error;
  List<Data>? data;
  String? message;

  GetValidateMpinResponse({this.error, this.data, this.message});

  GetValidateMpinResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  int? regId;
  String? regUsername;
  String? regEmail;
  String? regPassword;
  String? regMobile;
  String? regMpin;
  String? regStatus;
  String? regDatetime;
  String? regToken;

  Data(
      {this.regId,
      this.regUsername,
      this.regEmail,
      this.regPassword,
      this.regMobile,
      this.regMpin,
      this.regStatus,
      this.regDatetime,
      this.regToken});

  Data.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regUsername = json['reg_username'];
    regEmail = json['reg_email'];
    regPassword = json['reg_password'];
    regMobile = json['reg_mobile'];
    regMpin = json['reg_mpin'];
    regStatus = json['reg_status'];
    regDatetime = json['reg_datetime'];
    regToken = json['reg_token'];
  }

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
