class NewRegisterUserRequest {
  String? regUFirstName;
  String? regULastName;
  String? regUEmail;
  String? regUPassword;
  int? regUMobileNumber;

  NewRegisterUserRequest(
      {this.regUFirstName,
      this.regULastName,
      this.regUEmail,
      this.regUPassword,
      this.regUMobileNumber});

  NewRegisterUserRequest.fromJson(Map<String, dynamic> json) {
    regUFirstName = json['reg_u_firstName'];
    regULastName = json['reg_u_lastName'];
    regUEmail = json['reg_u_email'];
    regUPassword = json['reg_u_password'];
    regUMobileNumber = json['reg_u_mobileNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_u_firstName'] = regUFirstName;
    data['reg_u_lastName'] = regULastName;
    data['reg_u_email'] = regUEmail;
    data['reg_u_password'] = regUPassword;
    data['reg_u_mobileNumber'] = regUMobileNumber;
    return data;
  }
}
