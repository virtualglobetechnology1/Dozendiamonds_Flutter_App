import 'package:dozen_diamond/global/models/api_request_response.dart';

class DeleteUserStocksDraftRequest implements ApiRequestResponse {
  String? regId;
  List<int>? stockList;
  bool? forceDelete;

  DeleteUserStocksDraftRequest({this.regId, this.stockList, this.forceDelete});

  @override
  DeleteUserStocksDraftRequest fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    stockList = json['stockList'].cast<int>();
    forceDelete = json['forceDelete'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reg_id'] = this.regId;
    data['stockList'] = this.stockList;
    data['forceDelete'] = this.forceDelete;
    return data;
  }
}
