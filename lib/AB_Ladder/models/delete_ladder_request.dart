import '../../global/models/api_request_response.dart';

class DeleteLadderRequest implements ApiRequestResponse {
  int? ladId;
  String? ladName;
  String? stockName;

  DeleteLadderRequest({
    required this.ladId,
  });

  @override
  DeleteLadderRequest fromJson(Map<String, dynamic> json) {
    return DeleteLadderRequest(
      ladId: json['lad_id'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lad_id'] = ladId;
    return data;
  }
}
