class DeleteLadderRequest {
  int? ladId;
  // String? ladName;
  // String? stockName;

  DeleteLadderRequest({required this.ladId
      // , required this.ladName, required this.stockName
      });

  DeleteLadderRequest.fromJson(Map<String, dynamic> json) {
    ladId = json['lad_id'];
    // ladName = json['lad_name'];
    // stockName = json['stock_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    // data['lad_name'] = ladName;
    // data['stock_name'] = stockName;
    return data;
  }
}
