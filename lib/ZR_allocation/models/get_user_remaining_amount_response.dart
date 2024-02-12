class GetUserRemainingAmountResponse {
  bool? error;
  int? data;

  GetUserRemainingAmountResponse({this.error, this.data});

  GetUserRemainingAmountResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['data'] = this.data;
    return data;
  }
}
