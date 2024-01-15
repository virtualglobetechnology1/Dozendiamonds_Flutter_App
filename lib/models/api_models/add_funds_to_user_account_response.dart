class AddFundsToUserAccountResponse {
  String? msg;
  bool? status;

  AddFundsToUserAccountResponse({this.msg, this.status});

  AddFundsToUserAccountResponse.fromJson(Map<String, dynamic> json) {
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
