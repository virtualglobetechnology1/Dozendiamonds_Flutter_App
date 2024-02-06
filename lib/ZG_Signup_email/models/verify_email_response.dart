class VerifyEmailResponse {
  bool? status;
  String? message;

  VerifyEmailResponse({this.status, this.message});

  VerifyEmailResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = status;
    data['message'] = message;
    return data;
  }
}
