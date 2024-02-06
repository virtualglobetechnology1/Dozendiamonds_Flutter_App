class AddUserStocksDraftResponse {
  bool? error;
  String? message;

  AddUserStocksDraftResponse({this.error, this.message});

  AddUserStocksDraftResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['message'] = message;
    return data;
  }
}
