class AddRebalanceStockRequest {
  String? regId;
  String? rebalanceFrequency;

  AddRebalanceStockRequest({this.regId, this.rebalanceFrequency});

  AddRebalanceStockRequest.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    rebalanceFrequency = json['rebalanceFrequency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['rebalanceFrequency'] = rebalanceFrequency;
    return data;
  }
}
