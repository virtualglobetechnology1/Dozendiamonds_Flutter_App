import '../../global/models/api_request_response.dart';

class GetAllStockOrderListResponse implements ApiRequestResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetAllStockOrderListResponse({this.data, this.status, this.msg});

  @override
  GetAllStockOrderListResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? opoBuyId;
  int? opoBuyUnit;
  String? opoBuyStockName;
  String? opoBuyLadderName;
  int? userId;
  String? opoBuyEntry;
  String? opoCashGainAfterOrder;
  String? opoBuyRemainingCash;
  String? opoBuyStepSize;
  String? opoBuyTicketNum;
  int? opoDefBuyQty;
  String? currentPrice;
  bool? isReplicatedOpo;
  int? isDeleted;
  int? ladId;
  String? createdAt;
  String? updatedAt;
  String? orderType;
  int? time;
  int? opoSellId;
  int? opoSellUnit;
  String? opoSellStockName;
  String? opoSellLadName;
  String? opoSellEntry;
  String? opoSellRemainingCash;
  String? opoSellStepSize;
  String? opoSellTicketNum;
  int? opoDefSellQty;

  Data({
    this.opoBuyId,
    this.opoBuyUnit,
    this.opoBuyStockName,
    this.opoBuyLadderName,
    this.userId,
    this.opoBuyEntry,
    this.opoCashGainAfterOrder,
    this.opoBuyRemainingCash,
    this.opoBuyStepSize,
    this.opoBuyTicketNum,
    this.opoDefBuyQty,
    this.isReplicatedOpo,
    this.isDeleted,
    this.ladId,
    this.createdAt,
    this.updatedAt,
    this.orderType,
    this.time,
    this.opoSellId,
    this.opoSellUnit,
    this.opoSellStockName,
    this.opoSellLadName,
    this.opoSellEntry,
    this.opoSellRemainingCash,
    this.opoSellStepSize,
    this.opoSellTicketNum,
    this.opoDefSellQty,
    this.currentPrice,
  });

  @override
  Data fromJson(Map<String, dynamic> json) {
    opoBuyId = json['opo_buy_id'];
    opoBuyUnit = json['opo_buy_unit'];
    opoBuyStockName = json['opo_buy_stock_name'];
    opoBuyLadderName = json['opo_buy_ladder_name'];
    userId = json['user_id'];
    opoBuyEntry = json['opo_buy_entry'];
    opoCashGainAfterOrder = json['opo_cash_gain_after_order'];
    opoBuyRemainingCash = json['opo_buy_remaining_cash'];
    opoBuyStepSize = json['opo_buy_step_size'];
    opoBuyTicketNum = json['opo_buy_ticket_num'];
    opoDefBuyQty = json['opo_def_buy_qty'];
    isReplicatedOpo = json['is_replicated_opo'];
    isDeleted = json['is_deleted'];
    ladId = json['lad_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    orderType = json['order_type'];
    time = json['time'];
    opoSellId = json['opo_sell_id'];
    opoSellUnit = json['opo_sell_unit'];
    opoSellStockName = json['opo_sell_stock_name'];
    opoSellLadName = json['opo_sell_lad_name'];
    opoSellEntry = json['opo_sell_entry'];
    opoSellRemainingCash = json['opo_sell_remaining_cash'];
    opoSellStepSize = json['opo_sell_step_size'];
    opoSellTicketNum = json['opo_sell_ticket_num'];
    opoDefSellQty = json['opo_def_sell_qty'];
    currentPrice = json['current_price'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['opo_buy_id'] = this.opoBuyId;
    data['opo_buy_unit'] = this.opoBuyUnit;
    data['opo_buy_stock_name'] = this.opoBuyStockName;
    data['opo_buy_ladder_name'] = this.opoBuyLadderName;
    data['user_id'] = this.userId;
    data['opo_buy_entry'] = this.opoBuyEntry;
    data['opo_cash_gain_after_order'] = this.opoCashGainAfterOrder;
    data['opo_buy_remaining_cash'] = this.opoBuyRemainingCash;
    data['opo_buy_step_size'] = this.opoBuyStepSize;
    data['opo_buy_ticket_num'] = this.opoBuyTicketNum;
    data['opo_def_buy_qty'] = this.opoDefBuyQty;
    data['is_replicated_opo'] = this.isReplicatedOpo;
    data['is_deleted'] = this.isDeleted;
    data['lad_id'] = this.ladId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['current_price'] = this.currentPrice;
    data['order_type'] = this.orderType;
    data['time'] = this.time;
    data['opo_sell_id'] = this.opoSellId;
    data['opo_sell_unit'] = this.opoSellUnit;
    data['opo_sell_stock_name'] = this.opoSellStockName;
    data['opo_sell_lad_name'] = this.opoSellLadName;
    data['opo_sell_entry'] = this.opoSellEntry;
    data['opo_sell_remaining_cash'] = this.opoSellRemainingCash;
    data['opo_sell_step_size'] = this.opoSellStepSize;
    data['opo_sell_ticket_num'] = this.opoSellTicketNum;
    data['opo_def_sell_qty'] = this.opoDefSellQty;
    return data;
  }
}
