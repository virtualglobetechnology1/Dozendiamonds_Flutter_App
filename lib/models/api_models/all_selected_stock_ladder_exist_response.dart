class AllSelectedStockLadderExistResponse {
  String? msg;
  bool? isAllSelectedStockLadExist;
  bool? status;

  AllSelectedStockLadderExistResponse(
      {this.msg, this.isAllSelectedStockLadExist, this.status});

  AllSelectedStockLadderExistResponse.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    isAllSelectedStockLadExist = json['isAllSelectedStockLadExist'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['isAllSelectedStockLadExist'] = this.isAllSelectedStockLadExist;
    data['status'] = this.status;
    return data;
  }
}
