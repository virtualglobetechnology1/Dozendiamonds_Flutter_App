import '../../global/models/api_request_response.dart';

class ToggleLadderActivationStatusRequest implements ApiRequestResponse {
  int? ladId;
  String? ladStockName;
  String? ladLadderName;
  String? ladStatus;
  bool? ladReinvestProfit;

  ToggleLadderActivationStatusRequest({
    this.ladId,
    this.ladStockName,
    this.ladLadderName,
    this.ladStatus,
    this.ladReinvestProfit,
  });

  @override
  ToggleLadderActivationStatusRequest fromJson(Map<String, dynamic> json) {
    return ToggleLadderActivationStatusRequest(
      ladId: json['lad_id'],
      ladStockName: json['lad_stock_name'],
      ladLadderName: json['lad_ladder_name'],
      ladStatus: json['lad_status'],
      ladReinvestProfit: json['lad_reinvest_profit'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['lad_stock_name'] = ladStockName;
    data['lad_ladder_name'] = ladLadderName;
    data['lad_status'] = ladStatus;
    data['lad_reinvest_profit'] = ladReinvestProfit;
    return data;
  }
}
