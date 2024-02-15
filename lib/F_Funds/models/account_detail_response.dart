import '../../global/models/api_request_response.dart';

class AccountDetailResponse implements ApiRequestResponse {
  String? msg;
  bool? status;
  Data? data;

  AccountDetailResponse({this.msg, this.status, this.data});

  @override
  AccountDetailResponse fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    return this;
  }

  @override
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

class Data implements ApiRequestResponse {
  String? totalCash;
  String? totalCashNeededForActiveLadders;
  String? totalAvailableCashForNewLadder;

  Data({
    this.totalCash = "0.0",
    this.totalCashNeededForActiveLadders = "0.0",
    this.totalAvailableCashForNewLadder = "0.0",
  });

  @override
  Data fromJson(Map<String, dynamic> json) {
    totalCash = json['total_cash'];
    totalCashNeededForActiveLadders =
        json['total_cash_needed_for_active_ladders'];
    totalAvailableCashForNewLadder =
        json['total_available_cash_for_new_ladder'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_cash'] = this.totalCash;
    data['total_cash_needed_for_active_ladders'] =
        this.totalCashNeededForActiveLadders;
    data['total_available_cash_for_new_ladder'] =
        this.totalAvailableCashForNewLadder;
    return data;
  }
}
