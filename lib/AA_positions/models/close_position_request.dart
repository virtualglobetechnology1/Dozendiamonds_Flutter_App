import '../../global/models/api_request_response.dart';

class ClosePositionRequest implements ApiRequestResponse {
  String? posId;
  String? posStockName;
  String? posLadName;

  ClosePositionRequest({this.posId, this.posStockName, this.posLadName});

  @override
  ClosePositionRequest fromJson(Map<String, dynamic> json) {
    return ClosePositionRequest(
      posId: json['pos_id'],
      posStockName: json['pos_stock_name'],
      posLadName: json['pos_lad_name'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pos_id'] = this.posId;
    data['pos_stock_name'] = this.posStockName;
    data['pos_lad_name'] = this.posLadName;
    return data;
  }
}
