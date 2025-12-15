class ProfileData {
  int? regId;
  String? regEmail;
  String? regUsername;
  String? regMobile;
  String? regUserCity;
  String? regUserState;
  String? regCountry;
  String? broker;
  String? regDateTime;
  String? brokerName;
  String? clientCode;
  bool? emailVerified;
  bool? phoneVerified;
  bool? isMpinGenerated;

  ProfileData({
    this.regId,
    this.regEmail,
    this.regUsername,
    this.regMobile,
    this.regUserCity,
    this.regUserState,
    this.regCountry,
    this.broker,
    this.regDateTime,
    this.brokerName,
    this.clientCode,
    this.emailVerified,
    this.phoneVerified,
    this.isMpinGenerated,
  });

  ProfileData.fromJson(Map<String, dynamic> json) {
    regId = json['reg_id'];
    regEmail = json['reg_email'];
    regUsername = json['reg_username'];
    regMobile = json['reg_mobile'];
    regUserCity = json['reg_user_city'];
    regUserState = json['reg_user_state'];
    regCountry = json['reg_country'];
    broker = json['broker'];
    regDateTime = json['reg_datetime'] ?? DateTime.now().toString();
    brokerName = json['broker_name'];
    clientCode = json['client_code'];
    emailVerified = (json['email_verified'] == null)
        ? true
        : (json['email_verified'].toString() == 'false')
        ? false
        : true;
    phoneVerified = (json['phone_verified'] == null)
        ? true
        : (json['phone_verified'].toString() == 'false')
        ? false
        : true;
    isMpinGenerated = (json['mpin_exist'] == null)
        ? true
        : (json['mpin_exist'].toString() == 'false')
        ? false
        : true;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reg_id'] = this.regId;
    data['reg_email'] = this.regEmail;
    data['reg_username'] = this.regUsername;
    data['reg_mobile'] = this.regMobile;
    data['reg_user_city'] = this.regUserCity;
    data['reg_user_state'] = this.regUserState;
    data['reg_country'] = this.regCountry;
    data['broker'] = this.broker;
    data['reg_datetime'] = this.regDateTime;
    data['broker_name'] = this.brokerName;
    data['client_code'] = this.clientCode;
    data['email_verified'] = this.emailVerified;
    data['phone_verified'] = this.phoneVerified;
    data['mpin_exist'] = this.isMpinGenerated;
    return data;
  }
}