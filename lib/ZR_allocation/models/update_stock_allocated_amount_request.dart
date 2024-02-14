import 'package:dozen_diamond/global/models/api_request_response.dart';

class UpdateStockAllocatedAmountRequest implements ApiRequestResponse {
  List<Data>? data;

  UpdateStockAllocatedAmountRequest({this.data});

  @override
  UpdateStockAllocatedAmountRequest fromJson(Map<String, dynamic> json) {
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? symId;
  String? allocatedAmount;

  Data({this.symId, this.allocatedAmount});

  @override
  Data fromJson(Map<String, dynamic> json) {
    symId = json['sym_id'];
    allocatedAmount = json['allocated_amount'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sym_id'] = this.symId;
    data['allocated_amount'] = this.allocatedAmount;
    return data;
  }
}
