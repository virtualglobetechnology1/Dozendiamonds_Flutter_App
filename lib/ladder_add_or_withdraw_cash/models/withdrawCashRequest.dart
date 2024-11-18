import 'package:dozen_diamond/global/models/api_request_response.dart';

class WithdrawCashRequest implements ApiRequestResponse {
  int? ladId;
  int? stocksToBeSold;
  int? newCashWithdraw;
  int? time;

  WithdrawCashRequest(
      {this.ladId, this.stocksToBeSold, this.newCashWithdraw, this.time});

  WithdrawCashRequest fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    stocksToBeSold = json['stocks_to_be_bought'];
    newCashWithdraw = json['new_cash_added'];
    time = json['time'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_id'] = this.ladId;
    data['stocks_to_be_sold'] = this.stocksToBeSold;
    data['new_cash_withdraw'] = this.newCashWithdraw;
    data['time'] = this.time;
    return data;
  }
}
