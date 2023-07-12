class RegisterUserRequest {
  String? firstName;
  String? lastName;
  String? password;
  String? confirmPassword;
  String? emailId;
  String? mobileNo;

  RegisterUserRequest({
    this.firstName,
    this.lastName,
    this.password,
    this.emailId,
    this.mobileNo,
    this.confirmPassword,
  });

  RegisterUserRequest.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
    emailId = json['emailId'];
    mobileNo = json['mobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['password'] = password;
    data['confirmPassword'] = confirmPassword;
    data['emailId'] = emailId;
    data['mobileNo'] = mobileNo;
    return data;
  }
}
