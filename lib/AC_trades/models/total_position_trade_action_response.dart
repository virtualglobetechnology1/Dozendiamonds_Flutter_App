class TotalPositionTradeActionResponse {
  Data? data;
  String? msg;
  bool? status;

  TotalPositionTradeActionResponse({this.data, this.msg, this.status});

  TotalPositionTradeActionResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? totalUnit;
  int? curntPositionUnit;
  String? curntBalance;
  String? futureBalance;

  Data(
      {this.totalUnit,
      this.curntPositionUnit,
      this.curntBalance,
      this.futureBalance});

  Data.fromJson(Map<String, dynamic> json) {
    totalUnit = json['total_unit'];
    curntPositionUnit = json['curnt_position_unit'];
    curntBalance = json['curnt_balance'];
    futureBalance = json['future_balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_unit'] = this.totalUnit;
    data['curnt_position_unit'] = this.curntPositionUnit;
    data['curnt_balance'] = this.curntBalance;
    data['future_balance'] = this.futureBalance;
    return data;
  }
}
