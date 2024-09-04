import 'package:dozen_diamond/global/models/api_request_response.dart';

class AccountCashDetailsResponse extends ApiRequestResponse {
  bool? status;
  String? message;
  Data? data;

  AccountCashDetailsResponse({this.status, this.message, this.data});

  AccountCashDetailsResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    return this;
  }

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

class Data extends ApiRequestResponse {
  String? accountUnallocatedCashLeftForTrading;
  String? accountCashLeftInActiveLadders;
  String? accountCashNeededForActiveLadders;
  String? accountExtraCashLeft;
  String? accountExtraCashGenerated;
  String? accountCashLeftForNewLadders;
  String? accountFundsInPlay;
  String? accountCashLeft;

  Data(
      {this.accountUnallocatedCashLeftForTrading,
      this.accountCashLeftInActiveLadders,
      this.accountCashNeededForActiveLadders,
      this.accountExtraCashLeft,
      this.accountExtraCashGenerated,
      this.accountCashLeftForNewLadders,
      this.accountFundsInPlay,
      this.accountCashLeft});

  Data fromJson(Map<String, dynamic> json) {
    accountUnallocatedCashLeftForTrading =
        json['account_unallocated_cash_left_for_trading'];
    accountCashLeftInActiveLadders =
        json['account_cash_left_in_active_ladders'];
    accountCashNeededForActiveLadders =
        json['account_cash_needed_for_active_ladders'];
    accountExtraCashLeft = json['account_extra_cash_left'];
    accountExtraCashGenerated = json['account_extra_cash_generated'];
    accountCashLeftForNewLadders = json['account_cash_left_for_new_ladders'];
    accountFundsInPlay = json['account_funds_in_play'];
    accountCashLeft = json['account_cash_left'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['account_unallocated_cash_left_for_trading'] =
        this.accountUnallocatedCashLeftForTrading;
    data['account_cash_left_in_active_ladders'] =
        this.accountCashLeftInActiveLadders;
    data['account_cash_needed_for_active_ladders'] =
        this.accountCashNeededForActiveLadders;
    data['account_extra_cash_left'] = this.accountExtraCashLeft;
    data['account_extra_cash_generated'] = this.accountExtraCashGenerated;
    data['account_cash_left_for_new_ladders'] =
        this.accountCashLeftForNewLadders;
    data['account_funds_in_play'] = this.accountFundsInPlay;
    data['account_cash_left'] = this.accountCashLeft;
    return data;
  }
}
