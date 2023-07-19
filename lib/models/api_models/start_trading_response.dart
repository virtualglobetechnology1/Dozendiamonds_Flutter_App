class StartTradingResponse {
  List<int>? data;
  String? msg;
  bool? status;

  StartTradingResponse({this.data, this.msg, this.status});

  StartTradingResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = json['data'].cast<int>();
    }

    msg = json['msg'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['msg'] = msg;
    data['status'] = status;
    return data;
  }
}
