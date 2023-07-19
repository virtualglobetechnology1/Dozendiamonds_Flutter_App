class NewRegisterUserResponse {
  Data? data;
  bool? status;

  NewRegisterUserResponse({this.data, this.status});

  NewRegisterUserResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    return data;
  }
}

class Data {
  String? regUStatus;
  int? id;
  String? regUFirstName;
  String? regULastName;
  String? regUEmail;
  String? regUPassword;
  int? regUMobileNumber;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.regUStatus,
      this.id,
      this.regUFirstName,
      this.regULastName,
      this.regUEmail,
      this.regUPassword,
      this.regUMobileNumber,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    regUStatus = json['reg_u_status'];
    id = json['id'];
    regUFirstName = json['reg_u_firstName'];
    regULastName = json['reg_u_lastName'];
    regUEmail = json['reg_u_email'];
    regUPassword = json['reg_u_password'];
    regUMobileNumber = json['reg_u_mobileNumber'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_u_status'] = regUStatus;
    data['id'] = id;
    data['reg_u_firstName'] = regUFirstName;
    data['reg_u_lastName'] = regULastName;
    data['reg_u_email'] = regUEmail;
    data['reg_u_password'] = regUPassword;
    data['reg_u_mobileNumber'] = regUMobileNumber;
    data['updatedAt'] = updatedAt;
    data['createdAt'] = createdAt;
    return data;
  }
}
