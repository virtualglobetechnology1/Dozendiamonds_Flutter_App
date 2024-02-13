class LadderCreationStockList {
  String? msg;
  bool? status;
  List<Data>? data;

  LadderCreationStockList({this.msg, this.status, this.data});

  LadderCreationStockList.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? clpId;
  int? clpUserId;
  int? clpStockId;
  bool? isLadderCreated;
  String? clpStockName;
  List<LadderName>? ladderName;

  Data(
      {this.clpId,
      this.clpUserId,
      this.clpStockId,
      this.isLadderCreated,
      this.clpStockName,
      this.ladderName});

  Data.fromJson(Map<String, dynamic> json) {
    clpId = json['clp_id'];
    clpUserId = json['clp_user_id'];
    clpStockId = json['clp_stock_id'];
    isLadderCreated = json['is_ladder_created'];
    clpStockName = json['clp_stock_name'];
    if (json['ladderName'] != null) {
      ladderName = <LadderName>[];
      json['ladderName'].forEach((v) {
        ladderName!.add(new LadderName.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['clp_id'] = this.clpId;
    data['clp_user_id'] = this.clpUserId;
    data['clp_stock_id'] = this.clpStockId;
    data['is_ladder_created'] = this.isLadderCreated;
    data['clp_stock_name'] = this.clpStockName;
    if (this.ladderName != null) {
      data['ladderName'] = this.ladderName!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LadderName {
  String? ladLadderName;
  String? ladStatus;
  String? ladStockName;

  LadderName({this.ladLadderName, this.ladStatus, this.ladStockName});

  LadderName.fromJson(Map<String, dynamic> json) {
    ladLadderName = json['lad_ladder_name'];
    ladStatus = json['lad_status'];
    ladStockName = json['lad_stock_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_ladder_name'] = this.ladLadderName;
    data['lad_status'] = this.ladStatus;
    data['lad_stock_name'] = this.ladStockName;
    return data;
  }
}
