import 'package:dozen_diamond/global/models/api_request_response.dart';

class RegisterUserRequest implements ApiRequestResponse {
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

  @override
  RegisterUserRequest fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
    emailId = json['emailId'];
    mobileNo = json['mobileNo'];
    return this;
  }

  @override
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
