class BrokerData {
  int? brokerListId;
  String? brokerName;
  String? brokerImage;
  bool? isIntegratedIntoSystem;
  bool? isLoggedIn;

  BrokerData(
      {this.brokerListId,
        this.brokerName,
        this.brokerImage,
        this.isIntegratedIntoSystem,
        this.isLoggedIn,
      });

  BrokerData.fromJson(Map<String, dynamic> json) {
    brokerListId = json['broker_list_id'];
    brokerName = json['broker_name'];
    brokerImage = json['broker_image'];
    isIntegratedIntoSystem = json['isIntegratedIntoSystem'];
    isLoggedIn = json['is_logged_in'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['broker_list_id'] = this.brokerListId;
    data['broker_name'] = this.brokerName;
    data['broker_image'] = this.brokerImage;
    data['isIntegratedIntoSystem'] = this.isIntegratedIntoSystem;
    data['is_logged_in'] = this.isLoggedIn;
    return data;
  }
}