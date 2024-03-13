import '../../global/models/api_request_response.dart';

class DeleteUserStocksDraftRequest implements ApiRequestResponse {
  String? regId;
  List<int>? stockList;

  DeleteUserStocksDraftRequest({this.regId, this.stockList});

  @override
  DeleteUserStocksDraftRequest fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    stockList = json['stockList'].cast<int>();
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_id'] = regId;
    data['stockList'] = stockList;
    return data;
  }
}
