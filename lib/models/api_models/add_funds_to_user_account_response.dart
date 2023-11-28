class AddFundsToUserAccountResponse {
  String? msg;
  bool? status;
  Data? data;

  AddFundsToUserAccountResponse({this.msg, this.status, this.data});

  AddFundsToUserAccountResponse.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? usrAccuntTca;

  Data({this.usrAccuntTca});

  Data.fromJson(Map<String, dynamic> json) {
    usrAccuntTca = json['usr_accunt_tca'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['usr_accunt_tca'] = this.usrAccuntTca;
    return data;
  }
}
