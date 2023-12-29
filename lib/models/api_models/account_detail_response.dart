class AccountDetailResponse {
  String? msg;
  bool? status;
  Data? data;

  AccountDetailResponse({this.msg, this.status, this.data});

  AccountDetailResponse.fromJson(Map<String, dynamic> json) {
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
  String? totalCashForActiveLadders;
  String? totalAvailableCashInAccount;

  Data({this.totalCashForActiveLadders, this.totalAvailableCashInAccount});

  Data.fromJson(Map<String, dynamic> json) {
    totalCashForActiveLadders = json['total_cash_for_active_ladders'];
    totalAvailableCashInAccount = json['total_available_cash_in_account'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_cash_for_active_ladders'] = this.totalCashForActiveLadders;
    data['total_available_cash_in_account'] = this.totalAvailableCashInAccount;
    return data;
  }
}
