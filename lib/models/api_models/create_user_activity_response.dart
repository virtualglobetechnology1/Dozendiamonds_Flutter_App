class CreateUserActivityResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateUserActivityResponse({this.data, this.status, this.msg});

  CreateUserActivityResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  int? actId;
  String? actMessageTitle;
  String? actMessageSubtitle;
  int? userId;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.actId,
      this.actMessageTitle,
      this.actMessageSubtitle,
      this.userId,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    actId = json['act_id'];
    actMessageTitle = json['act_message_title'];
    actMessageSubtitle = json['act_message_subtitle'];
    userId = json['user_id'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['act_id'] = actId;
    data['act_message_title'] = actMessageTitle;
    data['act_message_subtitle'] = actMessageSubtitle;
    data['user_id'] = userId;
    data['updatedAt'] = updatedAt;
    data['createdAt'] = createdAt;
    return data;
  }
}
