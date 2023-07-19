class CreateUserActivityRequest {
  String? actMessageTitle;
  String? actMessageSubtitle;

  CreateUserActivityRequest({this.actMessageTitle, this.actMessageSubtitle});

  CreateUserActivityRequest.fromJson(Map<String, dynamic> json) {
    actMessageTitle = json['act_message_title'];
    actMessageSubtitle = json['act_message_subtitle'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['act_message_title'] = actMessageTitle;
    data['act_message_subtitle'] = actMessageSubtitle;
    return data;
  }
}
