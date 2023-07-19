class GetUserActivityResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetUserActivityResponse({this.data, this.status, this.msg});

  GetUserActivityResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
  String? createdAt;
  String? updatedAt;

  Data(
      {this.actId,
      this.actMessageTitle,
      this.actMessageSubtitle,
      this.userId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    actId = json['act_id'];
    actMessageTitle = json['act_message_title'];
    actMessageSubtitle = json['act_message_subtitle'];
    userId = json['user_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['act_id'] = actId;
    data['act_message_title'] = actMessageTitle;
    data['act_message_subtitle'] = actMessageSubtitle;
    data['user_id'] = userId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
