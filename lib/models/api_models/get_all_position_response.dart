// class GetAllPositionResponse {
//   bool? status;
//   String? msg;
//   List<Data>? data;

//   GetAllPositionResponse({this.status, this.msg, this.data});

//   GetAllPositionResponse.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     msg = json['msg'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['msg'] = this.msg;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class Data {
//   int? posId;
//   int? posTotalBuyQty;
//   String? posStockName;
//   int? userId;
//   int? posTtlPL;posTtlPL
//   String? createdAt;
//   String? updatedAt;

//   Data(
//       {this.posId,
//       this.posTotalBuyQty,
//       this.posStockName,
//       this.userId,
//       this.posTtlPL,
//       this.createdAt,
//       this.updatedAt});

//   Data.fromJson(Map<String, dynamic> json) {
//     posId = json['pos_id'];
//     posTotalBuyQty = json['pos_total_buy_qty'];
//     posStockName = json['pos_stock_name'];
//     userId = json['user_id'];
//     posTtlPL = json['pos_ttl_p_l'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['pos_id'] = this.posId;
//     data['pos_total_buy_qty'] = this.posTotalBuyQty;
//     data['pos_stock_name'] = this.posStockName;
//     data['user_id'] = this.userId;
//     data['pos_ttl_p_l'] = this.posTtlPL;
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     return data;
//   }
// }
class GetAllPositionResponse {
  bool? status;
  String? msg;
  List<Data>? data;

  GetAllPositionResponse({this.status, this.msg, this.data});

  GetAllPositionResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? posId;
  int? posTotalBuyQty;
  String? posStockName;
  String? posLadName;
  int? userId;
  String? posStatus;
  String? createdAt;
  String? updatedAt;
  int? posTtlPL;
  int? totalReturn;

  Data(
      {this.posId,
      this.posTotalBuyQty,
      this.posStockName,
      this.posLadName,
      this.userId,
      this.posStatus,
      this.createdAt,
      this.updatedAt,
      this.posTtlPL,
      this.totalReturn});

  Data.fromJson(Map<String, dynamic> json) {
    posId = json['pos_id'];
    posTotalBuyQty = json['pos_total_buy_qty'];
    posStockName = json['pos_stock_name'];
    posLadName = json['pos_lad_name'];
    userId = json['user_id'];
    posStatus = json['pos_status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    posTtlPL = json['pos_ttl_p_l'];
    totalReturn = json['total_return'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pos_id'] = this.posId;
    data['pos_total_buy_qty'] = this.posTotalBuyQty;
    data['pos_stock_name'] = this.posStockName;
    data['pos_lad_name'] = this.posLadName;
    data['user_id'] = this.userId;
    data['pos_status'] = this.posStatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['pos_ttl_p_l'] = this.posTtlPL;
    data['total_return'] = this.totalReturn;
    return data;
  }
}
