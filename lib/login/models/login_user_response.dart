class LoginUserResponse {
  bool? error;
  Data? data;
  String? message;

  LoginUserResponse({this.error, this.data, this.message});

  LoginUserResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  int? regId;
  String? regUsername;
  bool? regMpinExist;

  Data({this.regId, this.regUsername, this.regMpinExist});

  Data.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regUsername = json['reg_username'];
    regMpinExist = json['reg_mpin_exist'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reg_id'] = this.regId;
    data['reg_username'] = this.regUsername;
    data['reg_mpin_exist'] = this.regMpinExist;
    return data;
  }
}
