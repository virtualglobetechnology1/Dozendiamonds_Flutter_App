class LadderCreationStockListUpdateValuesRequest {
  int? clpId;
  double? clpTargetPrice;
  double? clpMinimumPrice;
  int? clpInitialBuyQuantity;
  double? clpCashAllocated;
  int? clpDefaultBuySellQuantity;
  double? clpStepSize;

  LadderCreationStockListUpdateValuesRequest(
      {this.clpId,
      this.clpTargetPrice,
      this.clpMinimumPrice,
      this.clpInitialBuyQuantity,
      this.clpCashAllocated,
      this.clpDefaultBuySellQuantity,
      this.clpStepSize});

  LadderCreationStockListUpdateValuesRequest.fromJson(
      Map<String, dynamic> json) {
    clpId = json['clp_id'];
    clpTargetPrice = json['clp_target_price'];
    clpMinimumPrice = json['clp_minimum_price'];
    clpInitialBuyQuantity = json['clp_initial_buy_quantity'];
    clpCashAllocated = json['clp_cash_allocated'];
    clpDefaultBuySellQuantity = json['clp_default_buy_sell_quantity'];
    clpStepSize = json['clp_step_size'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['clp_id'] = this.clpId;
    data['clp_target_price'] = this.clpTargetPrice;
    data['clp_minimum_price'] = this.clpMinimumPrice;
    data['clp_initial_buy_quantity'] = this.clpInitialBuyQuantity;
    data['clp_cash_allocated'] = this.clpCashAllocated;
    data['clp_default_buy_sell_quantity'] = this.clpDefaultBuySellQuantity;
    data['clp_step_size'] = this.clpStepSize;
    return data;
  }
}
