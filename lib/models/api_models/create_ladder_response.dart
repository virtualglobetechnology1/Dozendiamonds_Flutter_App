class CreateLadderResponse {
  Data? data;
  bool? status;
  String? msg;

  CreateLadderResponse({this.data, this.status, this.msg});

  CreateLadderResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  // String? ladLadderName;
  int? ladId;
  // int? ladInitialBuyQuantity;
  // int? ladInitialPurchasePrice;
  // int? ladTargetPrice;
  // bool? ladMarketOrder;
  // int? ladDefaultBuySellQuantity;
  // int? ladMinimumPrice;
  // String? ladStockName;
  // String? ladStatus;
  // int? userId;

  Data({
    // this.ladLadderName,
    this.ladId,
    // this.ladInitialBuyQuantity,
    // this.ladInitialPurchasePrice,
    // this.ladTargetPrice,
    // this.ladDefaultBuySellQuantity,
    // this.ladMinimumPrice,
    // this.ladStockName,
    // this.ladStatus,
    // this.ladMarketOrder,
    // this.userId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    // ladLadderName = json['lad_ladder_name'];
    ladId = json['lad_id'];
    // ladInitialBuyQuantity = json['lad_initial_buy_quantity'];
    // ladInitialPurchasePrice = json['lad_initial_purchase_price'];
    // ladTargetPrice = json['lad_target_price'];
    // ladDefaultBuySellQuantity = json['lad_default_buy_sell_quantity'];
    // ladMinimumPrice = json['lad_minimum_price'];
    // ladStockName = json['lad_stock_name'];
    // ladMarketOrder = json['lad_market_order'];
    // ladStatus = json['lad_status'];
    // userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    // data['lad_ladder_name'] = ladLadderName;
    data['lad_id'] = ladId;
    // data['lad_market_order'] = ladMarketOrder;
    // data['lad_initial_buy_quantity'] = ladInitialBuyQuantity;
    // data['lad_initial_purchase_price'] = ladInitialPurchasePrice;
    // data['lad_target_price'] = ladTargetPrice;
    // data['lad_default_buy_sell_quantity'] = ladDefaultBuySellQuantity;
    // data['lad_minimum_price'] = ladMinimumPrice;
    // data['lad_stock_name'] = ladStockName;
    // data['lad_status'] = ladStatus;
    // data['user_id'] = userId;
    return data;
  }
}
