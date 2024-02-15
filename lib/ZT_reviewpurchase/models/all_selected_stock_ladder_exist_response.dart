import 'package:dozen_diamond/global/models/api_request_response.dart';

class AllSelectedStockLadderExistResponse implements ApiRequestResponse {
  String? msg;
  bool? isAllSelectedStockLadExist;
  bool? status;

  AllSelectedStockLadderExistResponse(
      {this.msg, this.isAllSelectedStockLadExist, this.status});

  @override
  AllSelectedStockLadderExistResponse fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    isAllSelectedStockLadExist = json['isAllSelectedStockLadExist'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['isAllSelectedStockLadExist'] = this.isAllSelectedStockLadExist;
    data['status'] = this.status;
    return data;
  }
}
