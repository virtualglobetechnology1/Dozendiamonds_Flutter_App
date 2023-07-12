class NewLoginRequest {
  String? regUEmail;
  String? regUPassword;

  NewLoginRequest({this.regUEmail, this.regUPassword});

  NewLoginRequest.fromJson(Map<String, dynamic> json) {
    regUEmail = json['reg_u_email'];
    regUPassword = json['reg_u_password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_u_email'] = regUEmail;
    data['reg_u_password'] = regUPassword;
    return data;
  }
}
