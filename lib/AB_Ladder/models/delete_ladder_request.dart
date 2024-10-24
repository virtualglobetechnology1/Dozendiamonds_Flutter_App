import '../../global/models/api_request_response.dart';

class DeleteLadderRequest implements ApiRequestResponse {
  int? ladId;
  String? ladName;
  String? stockName;
  String? productType;
  double? limitPrice;

  DeleteLadderRequest({
    required this.ladId,
    this.productType,
    this.limitPrice
  });

  @override
  DeleteLadderRequest fromJson(Map<String, dynamic> json) {
    return DeleteLadderRequest(
      ladId: json['lad_id'],
      productType: json['productType'],
      limitPrice: json['pos_lad_name'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['productType'] = this.productType;
    data['limitPrice'] = this.limitPrice;
    return data;
  }
}
