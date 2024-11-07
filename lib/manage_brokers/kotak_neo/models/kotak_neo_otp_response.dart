class KotakNeoOtpResponse {
  bool? status;
  String? message;

  KotakNeoOtpResponse({this.status, this.message});

  KotakNeoOtpResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}