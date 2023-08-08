// class GetAllExecutedTradeListResponse {
//   List<Data>? data;
//   bool? status;
//   String? msg;

//   GetAllExecutedTradeListResponse({this.data, this.status, this.msg});

//   GetAllExecutedTradeListResponse.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(Data.fromJson(v));
//       });
//     }
//     status = json['status'];
//     msg = json['msg'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     data['status'] = status;
//     data['msg'] = msg;
//     return data;
//   }
// }

// class Data {
//   int? tradeId;
//   int? tradeUnit;
//   String? tradeStockName;
//   String? tradeLadderName;
//   int? userId;
//   String? tradeExePrice;
//   String? tradeType;
//   String? tradeRupeeAway;
//   String? tradeTicketNum;
//   String? createdAt;
//   String? updatedAt;

//   Data(
//       {this.tradeId,
//       this.tradeUnit,
//       this.tradeStockName,
//       this.tradeLadderName,
//       this.userId,
//       this.tradeRupeeAway,
//       this.tradeExePrice,
//       this.tradeType,
//       this.tradeTicketNum,
//       this.createdAt,
//       this.updatedAt});

//   Data.fromJson(Map<String, dynamic> json) {
//     tradeId = json['trade_id'];
//     tradeUnit = json['trade_unit'];
//     tradeStockName = json['trade_stock_name'];
//     tradeLadderName = json['trade_ladder_name'];
//     tradeRupeeAway = json['trade_rupee_away'] ?? "";
//     userId = json['user_id'];
//     tradeExePrice = json['trade_exe_price'];
//     tradeType = json['trade_type'];
//     tradeTicketNum = json['trade_ticket_num'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['trade_id'] = tradeId;
//     data['trade_unit'] = tradeUnit;
//     data['trade_rupee_away'] = tradeRupeeAway;
//     data['trade_stock_name'] = tradeStockName;
//     data['trade_ladder_name'] = tradeLadderName;
//     data['user_id'] = userId;
//     data['trade_exe_price'] = tradeExePrice;
//     data['trade_type'] = tradeType;
//     data['trade_ticket_num'] = tradeTicketNum;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     return data;
//   }
// }

class GetAllExecutedTradeListResponse {
  List<Data>? data;
  bool? status;
  String? msg;

  GetAllExecutedTradeListResponse({this.data, this.status, this.msg});

  GetAllExecutedTradeListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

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

class Data {
  int? tradeId;
  int? tradeUnit;
  String? tradeStockName;
  String? tradeLadderName;
  int? userId;
  String? tradeExePrice;
  String? tradeType;
  int? tradeDelete;
  int? tradeStatus;
  String? tradeRupeeAway;
  String? tradeTicketNum;
  String? createdAt;
  String? updatedAt;
  String? stockCurrentPrice;

  Data(
      {this.tradeId,
      this.tradeUnit,
      this.tradeStockName,
      this.tradeLadderName,
      this.userId,
      this.tradeExePrice,
      this.tradeType,
      this.tradeDelete,
      this.tradeStatus,
      this.tradeRupeeAway,
      this.tradeTicketNum,
      this.createdAt,
      this.updatedAt,
      this.stockCurrentPrice});

  Data.fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    tradeUnit = json['trade_unit'];
    tradeStockName = json['trade_stock_name'];
    tradeLadderName = json['trade_ladder_name'];
    userId = json['user_id'];
    tradeExePrice = json['trade_exe_price'];
    tradeType = json['trade_type'];
    tradeDelete = json['trade_delete'];
    tradeStatus = json['trade_status'];
    tradeRupeeAway = json['trade_rupee_away'];
    tradeTicketNum = json['trade_ticket_num'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    stockCurrentPrice = json['stock_current_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['trade_unit'] = this.tradeUnit;
    data['trade_stock_name'] = this.tradeStockName;
    data['trade_ladder_name'] = this.tradeLadderName;
    data['user_id'] = this.userId;
    data['trade_exe_price'] = this.tradeExePrice;
    data['trade_type'] = this.tradeType;
    data['trade_delete'] = this.tradeDelete;
    data['trade_status'] = this.tradeStatus;
    data['trade_rupee_away'] = this.tradeRupeeAway;
    data['trade_ticket_num'] = this.tradeTicketNum;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['stock_current_price'] = this.stockCurrentPrice;
    return data;
  }
}
