import 'package:dozen_diamond/global/models/api_request_response.dart';

class GetStocksAllocatedAmountResponse implements ApiRequestResponse {
  bool? error;
  String? remainingAmount;
  List<Data>? data;

  GetStocksAllocatedAmountResponse(
      {this.error, this.remainingAmount, this.data});

  @override
  GetStocksAllocatedAmountResponse fromJson(Map<String, dynamic> json) {
    error = json['error'];
    remainingAmount = json['remainingAmount'];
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = this.error;
    data['remainingAmount'] = this.remainingAmount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse {
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? symSymbol;
  String? symSectorName;
  int? symId;
  String? allocatedAmount;

  Data(
      {this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSymbol,
      this.symSectorName,
      this.symId,
      this.allocatedAmount});

  @override
  Data fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSymbol = json['sym_symbol'];
    symSectorName = json['sym_sector_name'];
    symId = json['sym_id'];
    allocatedAmount = json['allocated_amount'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sym_issuer_name'] = this.symIssuerName;
    data['sym_security_id'] = this.symSecurityId;
    data['sym_group'] = this.symGroup;
    data['sym_exchange'] = this.symExchange;
    data['sym_security_name'] = this.symSecurityName;
    data['sym_symbol'] = this.symSymbol;
    data['sym_sector_name'] = this.symSectorName;
    data['sym_id'] = this.symId;
    data['allocated_amount'] = this.allocatedAmount;
    return data;
  }
}
