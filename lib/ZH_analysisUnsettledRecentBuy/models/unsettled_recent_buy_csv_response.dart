class UnsettledRecentBuyCsvResponse {
  String? msg;
  bool? status;

  UnsettledRecentBuyCsvResponse({this.msg, this.status});

  UnsettledRecentBuyCsvResponse.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    return data;
  }
}
