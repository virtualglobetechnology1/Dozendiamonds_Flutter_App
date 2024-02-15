import '../../global/models/api_request_response.dart';

class DeleteLadderRequest implements ApiRequestResponse {
  int? ladId;
  String? ladName;
  String? stockName;

  DeleteLadderRequest({
    required this.ladId,
    // Uncomment the following lines if needed
    // required this.ladName,
    // required this.stockName,
  });

  @override
  DeleteLadderRequest fromJson(Map<String, dynamic> json) {
    return DeleteLadderRequest(
      ladId: json['lad_id'],
      // Uncomment the following lines if needed
      // ladName: json['lad_name'],
      // stockName: json['stock_name'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    // Uncomment the following lines if needed
    // data['lad_name'] = ladName;
    // data['stock_name'] = stockName;
    return data;
  }
}
