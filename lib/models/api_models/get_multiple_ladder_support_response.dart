class GetMultipleLadderSupportResponse {
  Data? data;
  bool? status;
  String? msg;

  GetMultipleLadderSupportResponse({this.data, this.status, this.msg});

  GetMultipleLadderSupportResponse.fromJson(Map<String, dynamic> json) {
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
  bool? regMultipleLadderSupport;

  Data({this.regMultipleLadderSupport});

  Data.fromJson(Map<String, dynamic> json) {
    regMultipleLadderSupport = json['reg_multiple_ladder_support'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_multiple_ladder_support'] = regMultipleLadderSupport;
    return data;
  }
}
