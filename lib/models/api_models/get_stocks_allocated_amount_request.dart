class GetStocksAllocatedAmountRequest {
  String? regId;

  GetStocksAllocatedAmountRequest({this.regId});

  GetStocksAllocatedAmountRequest.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    return data;
  }
}
