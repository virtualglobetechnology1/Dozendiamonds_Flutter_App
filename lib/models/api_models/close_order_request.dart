class CloseOrderRequest {
  String? orderId;
  String? orderType;

  CloseOrderRequest({this.orderId, this.orderType});

  CloseOrderRequest.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderType = json['order_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['order_type'] = this.orderType;
    return data;
  }
}
