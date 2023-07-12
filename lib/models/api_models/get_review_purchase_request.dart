class GetReviewPurchaseRequest {
  int? regId;

  GetReviewPurchaseRequest({this.regId});

  GetReviewPurchaseRequest.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    return data;
  }
}
