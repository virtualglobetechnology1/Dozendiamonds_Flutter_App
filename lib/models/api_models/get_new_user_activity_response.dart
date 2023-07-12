class GetNewUserActivityResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetNewUserActivityResponse({this.data, this.status, this.msg});

  GetNewUserActivityResponse.fromJson(Map<String, dynamic> json) {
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
  int? actId;
  String? actMessageTitle;
  ActMessageSubtitle? actMessageSubtitle;
  String? actType;
  int? userId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.actId,
      this.actMessageTitle,
      this.actMessageSubtitle,
      this.actType,
      this.userId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    actId = json['act_id'];
    actMessageTitle = json['act_message_title'];
    actMessageSubtitle = json['act_message_subtitle'] != null
        ? ActMessageSubtitle.fromJson(json['act_message_subtitle'])
        : null;
    actType = json['act_type'];
    userId = json['user_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['act_id'] = actId;
    data['act_message_title'] = actMessageTitle;
    if (actMessageSubtitle != null) {
      data['act_message_subtitle'] = actMessageSubtitle!.toJson();
    }
    data['act_type'] = actType;
    data['user_id'] = userId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class ActMessageSubtitle {
  double? tradeExePrice;
  int? buyQuantity;
  int? sellQuantity;
  int? profit;
  String? ticketNumber;
  double? currentPrice;
  double? totalReturn;
  int? totalQuantity;
  double? sellEntry;
  double? buyEntry;
  double? targetPrice;
  double? minimumPrice;
  int? stepSize;
  double? initialPurchasePrice;
  double? ladAmount;

  ActMessageSubtitle(
      {this.tradeExePrice,
      this.buyQuantity,
      this.sellQuantity,
      this.profit,
      this.ticketNumber,
      this.currentPrice,
      this.sellEntry,
      this.totalReturn,
      this.totalQuantity,
      this.buyEntry,
      this.targetPrice,
      this.minimumPrice,
      this.stepSize,
      this.initialPurchasePrice,
      this.ladAmount});

  ActMessageSubtitle.fromJson(Map<String, dynamic> json) {
    tradeExePrice = double.tryParse(json['trade_exe_price'].toString()) ?? 0.0;
    buyQuantity = int.tryParse(json['buyQuantity'].toString()) ?? 0;
    sellQuantity = json['sellQuantity'];
    profit = int.tryParse(json['profit'].toString()) ?? 0;
    totalQuantity = int.tryParse(json['totalQuantity'].toString()) ?? 0;
    totalReturn = double.tryParse(json['totalReturn'].toString()) ?? 0.0;
    ticketNumber = json['ticketNumber'].toString();
    currentPrice = double.tryParse(json['currentPrice'].toString()) ?? 0.0;
    sellEntry = double.tryParse(json['sell_entry'].toString()) ?? 0.0;
    buyEntry = double.tryParse(json['buy_entry'].toString()) ?? 0.0;
    targetPrice = double.tryParse(json['target_price'].toString()) ?? 0.0;
    minimumPrice = double.tryParse(json['minimum_price'].toString()) ?? 0.0;
    stepSize = int.tryParse(json['step_size'].toString()) ?? 0;
    initialPurchasePrice =
        double.tryParse(json['initial_purchase_price'].toString()) ?? 0.0;
    ladAmount = double.tryParse(json['lad_amount'].toString()) ?? 0.0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trade_exe_price'] = tradeExePrice;
    data['buyQuantity'] = buyQuantity;
    data['totalQuantity'] = totalQuantity;
    data['totalReturn'] = totalReturn;
    data['sellQuantity'] = sellQuantity;
    data['profit'] = profit;
    data['ticketNumber'] = ticketNumber;
    data['currentPrice'] = currentPrice;
    data['sell_entry'] = sellEntry;
    data['buy_entry'] = buyEntry;
    data['target_price'] = targetPrice;
    data['minimum_price'] = minimumPrice;
    data['step_size'] = stepSize;
    data['initial_purchase_price'] = initialPurchasePrice;
    data['lad_amount'] = ladAmount;
    return data;
  }
}
