import '../../global/models/api_request_response.dart';

class ClosePositionRequest implements ApiRequestResponse {
  int? postnId;
  String? productType;
  double? limitPrice;

  ClosePositionRequest({this.postnId, this.productType, this.limitPrice});

  @override
  ClosePositionRequest fromJson(Map<String, dynamic> json) {
    return ClosePositionRequest(
      postnId: json['postnId'],
      productType: json['productType'],
      limitPrice: json['pos_lad_name'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['postnId'] = this.postnId;
    data['productType'] = this.productType;
    data['limitPrice'] = this.limitPrice;
    return data;
  }
}
