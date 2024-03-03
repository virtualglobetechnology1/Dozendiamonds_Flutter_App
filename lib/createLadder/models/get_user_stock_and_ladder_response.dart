import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetUserStockAndLadderResponse implements ApiRequestResponse {
  String? message;
  bool? status;
  List<Data>? data;

  GetUserStockAndLadderResponse({this.message, this.status, this.data});

  @override
  GetUserStockAndLadderResponse fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  String? stockName;
  List<LadderName>? ladderName;

  Data({this.stockName, this.ladderName});

  @override
  Data fromJson(Map<String, dynamic> json) {
    stockName = json['stockName'];
    if (json['ladderName'] != null) {
      ladderName = <LadderName>[];
      json['ladderName'].forEach((v) {
        ladderName!.add(new LadderName().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stockName'] = this.stockName;
    if (this.ladderName != null) {
      data['ladderName'] = this.ladderName!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LadderName implements ApiRequestResponse {
  String? ladLadderName;
  String? ladStatus;
  String? ladStockName;

  LadderName({this.ladLadderName, this.ladStatus, this.ladStockName});

  @override
  LadderName fromJson(Map<String, dynamic> json) {
    ladLadderName = json['lad_ladder_name'];
    ladStatus = json['lad_status'];
    ladStockName = json['lad_stock_name'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_ladder_name'] = this.ladLadderName;
    data['lad_status'] = this.ladStatus;
    data['lad_stock_name'] = this.ladStockName;
    return data;
  }
}
