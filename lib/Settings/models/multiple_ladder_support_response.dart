class MultipleLadderSupportResponse {
  List<int>? data;
  bool? status;
  String? msg;

  MultipleLadderSupportResponse({this.data, this.status, this.msg});

  MultipleLadderSupportResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'].cast<int>();
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}
