class NewGenerateTokenResponse {
  Data? data;

  NewGenerateTokenResponse({this.data});

  NewGenerateTokenResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  bool? status;
  String? token;

  Data({this.status, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['Token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['Token'] = token;
    return data;
  }
}
