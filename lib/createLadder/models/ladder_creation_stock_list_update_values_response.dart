class LadderCreationStockListUpdateValuesResponse {
  String? msg;
  bool? status;
  Data? data;

  LadderCreationStockListUpdateValuesResponse(
      {this.msg, this.status, this.data});

  LadderCreationStockListUpdateValuesResponse.fromJson(
      Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? clpTargetPrice;
  String? clpMinimumPrice;
  int? clpInitialBuyQuantity;
  int? clpDefaultBuySellQuantity;
  String? clpStepSize;
  String? clpCashAllocated;

  Data(
      {this.clpTargetPrice,
      this.clpMinimumPrice,
      this.clpInitialBuyQuantity,
      this.clpDefaultBuySellQuantity,
      this.clpStepSize,
      this.clpCashAllocated});

  Data.fromJson(Map<String, dynamic> json) {
    clpTargetPrice = json['clp_target_price'];
    clpMinimumPrice = json['clp_minimum_price'];
    clpInitialBuyQuantity = json['clp_initial_buy_quantity'];
    clpDefaultBuySellQuantity = json['clp_default_buy_sell_quantity'];
    clpStepSize = json['clp_step_size'];
    clpCashAllocated = json['clp_cash_allocated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['clp_target_price'] = this.clpTargetPrice;
    data['clp_minimum_price'] = this.clpMinimumPrice;
    data['clp_initial_buy_quantity'] = this.clpInitialBuyQuantity;
    data['clp_default_buy_sell_quantity'] = this.clpDefaultBuySellQuantity;
    data['clp_step_size'] = this.clpStepSize;
    data['clp_cash_allocated'] = this.clpCashAllocated;
    return data;
  }
}
