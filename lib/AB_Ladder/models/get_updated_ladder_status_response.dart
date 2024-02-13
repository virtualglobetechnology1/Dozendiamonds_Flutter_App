class GetUpdatedLadderStatusResponse {
  List<int>? data;
  bool? status;
  String? msg;

  GetUpdatedLadderStatusResponse({this.data, this.status, this.msg});

  GetUpdatedLadderStatusResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] is List ? json['data'].cast<int>() : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}
