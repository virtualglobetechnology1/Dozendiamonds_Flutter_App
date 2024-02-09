class ActiveLadderListResponse {
  List<String>? data;
  bool? status;
  String? msg;

  ActiveLadderListResponse({this.data, this.status, this.msg});

  ActiveLadderListResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'].cast<String>();
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['data'] = this.data;
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}
