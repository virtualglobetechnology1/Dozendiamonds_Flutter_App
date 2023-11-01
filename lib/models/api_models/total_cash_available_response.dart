class TotalCashAvailableResponse {
  Data? data;
  bool? status;

  TotalCashAvailableResponse({this.data, this.status});

  TotalCashAvailableResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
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
