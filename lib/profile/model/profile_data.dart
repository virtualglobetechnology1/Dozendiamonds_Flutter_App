class ProfileData {
  int? regId;
  String? regEmail;
  String? regUsername;
  String? regMobile;
  String? regUserCity;
  String? regCountry;
  String? broker;
  String? regDateTime;
  String? brokerName;
  String? clientCode;


  ProfileData(
      {this.regId,
        this.regEmail,
        this.regUsername,
        this.regMobile,
        this.regUserCity,
        this.regCountry,
        this.broker,
        this.regDateTime,
        this.brokerName,
        this.clientCode,
      });

  ProfileData.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regEmail = json['reg_email'];
    regUsername = json['reg_username'];
    regMobile = json['reg_mobile'];
    regUserCity = json['reg_user_city'];
    regCountry = json['reg_country'];
    broker = json['broker'];
    regDateTime = json['reg_datetime'] ?? DateTime.now().toString();
    brokerName = json['broker_name'];
    clientCode = json['client_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reg_id'] = this.regId;
    data['reg_email'] = this.regEmail;
    data['reg_username'] = this.regUsername;
    data['reg_mobile'] = this.regMobile;
    data['reg_user_city'] = this.regUserCity;
    data['reg_country'] = this.regCountry;
    data['broker'] = this.broker;
    data['reg_datetime'] = this.regDateTime;
    data['broker_name'] = this.brokerName;
    data['client_code'] = this.clientCode;
    return data;
  }
}