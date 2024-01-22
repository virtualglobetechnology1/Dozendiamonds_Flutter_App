class DeleteUserStocksDraftResponse {
  bool? status;
  String? message;
  Data? data;

  DeleteUserStocksDraftResponse({this.status, this.message, this.data});

  DeleteUserStocksDraftResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<String>? ladders;

  Data({this.ladders});

  Data.fromJson(Map<String, dynamic> json) {
    ladders = json['Ladders'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ladders'] = this.ladders;
    return data;
  }
}
