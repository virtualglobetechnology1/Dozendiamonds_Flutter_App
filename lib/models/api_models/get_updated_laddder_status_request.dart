class GetUpdatedLadderStatusRequest {
  int? ladId;
  String? ladStockName;
  String? ladLadderName;
  String? ladStatus;
  bool? ladReinvestProfit;

  GetUpdatedLadderStatusRequest(
      {this.ladId,
      this.ladStockName,
      this.ladLadderName,
      this.ladStatus,
      this.ladReinvestProfit});

  GetUpdatedLadderStatusRequest.fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    ladStockName = json['lad_stock_name'];
    ladLadderName = json['lad_ladder_name'];
    ladStatus = json['lad_status'];
    ladReinvestProfit = json['lad_reinvest_profit'];
  }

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
