class GetAllStockOrderListResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetAllStockOrderListResponse({this.data, this.status, this.msg});

  GetAllStockOrderListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['msg'] = msg;
    return data;
  }
}

class Data {
  int? opoBuyId;
  int? opoBuyUnit;
  String? opoBuyStockName;
  String? opoBuyLadderName;
  int? userId;
  String? opoBuyEntry;
  String? opoBuyOrderCost;
  String? opoBuyRemainingCash;
  String? opoBuyStepSize;
  String? opoBuyTicketNum;
  int? opoDefBuyQty;
  String? createdAt;
  String? updatedAt;
  String? orderType;
  int? opoSellId;
  int? opoSellUnit;
  String? opoSellStockName;
  String? opoSellLadName;
  String? opoSellEntry;
  String? opoSellOrderReturn;
  String? opoSellRemainingCash;
  String? opoSellStepSize;
  String? opoSellTicketNum;
  int? opoDefSellQty;

  Data(
      {this.opoBuyId,
      this.opoBuyUnit,
      this.opoBuyStockName,
      this.opoBuyLadderName,
      this.userId,
      this.opoBuyEntry,
      this.opoBuyOrderCost,
      this.opoBuyRemainingCash,
      this.opoBuyStepSize,
      this.opoBuyTicketNum,
      this.opoDefBuyQty,
      this.createdAt,
      this.updatedAt,
      this.orderType,
      this.opoSellId,
      this.opoSellUnit,
      this.opoSellStockName,
      this.opoSellLadName,
      this.opoSellEntry,
      this.opoSellOrderReturn,
      this.opoSellRemainingCash,
      this.opoSellStepSize,
      this.opoSellTicketNum,
      this.opoDefSellQty});

  Data.fromJson(Map<String, dynamic> json) {
    opoBuyId = json['opo_buy_id'];
    opoBuyUnit = json['opo_buy_unit'];
    opoBuyStockName = json['opo_buy_stock_name'];
    opoBuyLadderName = json['opo_buy_ladder_name'];
    userId = json['user_id'];
    opoBuyEntry = json['opo_buy_entry'];
    opoBuyOrderCost = json['opo_buy_order_cost'];
    opoBuyRemainingCash = json['opo_buy_remaining_cash'];
    opoBuyStepSize = json['opo_buy_step_size'];
    opoBuyTicketNum = json['opo_buy_ticket_num'];
    opoDefBuyQty = json['opo_def_buy_qty'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    orderType = json['order_type'];
    opoSellId = json['opo_sell_id'];
    opoSellUnit = json['opo_sell_unit'];
    opoSellStockName = json['opo_sell_stock_name'];
    opoSellLadName = json['opo_sell_lad_name'];
    opoSellEntry = json['opo_sell_entry'];
    opoSellOrderReturn = json['opo_sell_order_return'];
    opoSellRemainingCash = json['opo_sell_remaining_cash'];
    opoSellStepSize = json['opo_sell_step_size'];
    opoSellTicketNum = json['opo_sell_ticket_num'];
    opoDefSellQty = json['opo_def_sell_qty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['opo_buy_id'] = opoBuyId;
    data['opo_buy_unit'] = opoBuyUnit;
    data['opo_buy_stock_name'] = opoBuyStockName;
    data['opo_buy_ladder_name'] = opoBuyLadderName;
    data['user_id'] = userId;
    data['opo_buy_entry'] = opoBuyEntry;
    data['opo_buy_order_cost'] = opoBuyOrderCost;
    data['opo_buy_remaining_cash'] = opoBuyRemainingCash;
    data['opo_buy_step_size'] = opoBuyStepSize;
    data['opo_buy_ticket_num'] = opoBuyTicketNum;
    data['opo_def_buy_qty'] = opoDefBuyQty;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['order_type'] = orderType;
    data['opo_sell_id'] = opoSellId;
    data['opo_sell_unit'] = opoSellUnit;
    data['opo_sell_stock_name'] = opoSellStockName;
    data['opo_sell_lad_name'] = opoSellLadName;
    data['opo_sell_entry'] = opoSellEntry;
    data['opo_sell_order_return'] = opoSellOrderReturn;
    data['opo_sell_remaining_cash'] = opoSellRemainingCash;
    data['opo_sell_step_size'] = opoSellStepSize;
    data['opo_sell_ticket_num'] = opoSellTicketNum;
    data['opo_def_sell_qty'] = opoDefSellQty;
    return data;
  }
}
