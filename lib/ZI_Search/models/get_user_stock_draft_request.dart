class GetUserStockDraftRequest {
  String? regId;

  GetUserStockDraftRequest({this.regId});

  GetUserStockDraftRequest.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    return data;
  }
}
