import 'package:dozen_diamond/global/models/api_request_response.dart';

class AddCashRequest implements ApiRequestResponse {
  int? ladId;
  int? stocksToBeBought;
  int? newCashAdded;
  double? newCashNeeded;
  int? time;

  AddCashRequest(
      {this.ladId,
      this.stocksToBeBought,
      this.newCashAdded,
      this.newCashNeeded,
      this.time});

  AddCashRequest fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    stocksToBeBought = json['stocks_to_be_bought'];
    newCashAdded = json['new_cash_added'];
    newCashNeeded = json['new_cash_needed'];
    time = json['time'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_id'] = this.ladId;
    data['stocks_to_be_bought'] = this.stocksToBeBought;
    data['new_cash_added'] = this.newCashAdded;
    data['new_cash_needed'] = this.newCashNeeded;
    data['time'] = this.time;
    return data;
  }
}
