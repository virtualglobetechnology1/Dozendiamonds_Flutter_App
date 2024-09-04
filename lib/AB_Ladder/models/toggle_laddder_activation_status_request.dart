import '../../global/models/api_request_response.dart';

class ToggleLadderActivationStatusRequest implements ApiRequestResponse {
  int? ladId;
  String? ladStatus;
  bool? ladReinvestProfit;

  ToggleLadderActivationStatusRequest({
    this.ladId,
    this.ladStatus,
    this.ladReinvestProfit,
  });

  @override
  ToggleLadderActivationStatusRequest fromJson(Map<String, dynamic> json) {
    return ToggleLadderActivationStatusRequest(
      ladId: json['lad_id'],
      ladStatus: json['lad_status'],
      ladReinvestProfit: json['lad_reinvest_profit'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    data['lad_status'] = ladStatus;
    data['lad_reinvest_profit'] = ladReinvestProfit;
    return data;
  }
}
