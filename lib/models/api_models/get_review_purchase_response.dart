class GetReviewPurchaseResponse {
  bool? error;
  int? remainingAmount;
  List<Data>? data;

  GetReviewPurchaseResponse({this.error, this.remainingAmount, this.data});

  GetReviewPurchaseResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    remainingAmount = json['remainingAmount'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['remainingAmount'] = remainingAmount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? symSymbol;
  String? symSectorName;
  int? symId;
  int? allocatedAmount;
  int? stockCurrentPrice;

  Data(
      {this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSymbol,
      this.symSectorName,
      this.symId,
      this.allocatedAmount,
      this.stockCurrentPrice});

  Data.fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSymbol = json['sym_symbol'];
    symSectorName = json['sym_sector_name'];
    symId = json['sym_id'];
    allocatedAmount = json['allocated_amount'];
    stockCurrentPrice =
        double.tryParse(json['stockCurrentPrice'].toString())?.toInt() ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sym_issuer_name'] = symIssuerName;
    data['sym_security_id'] = symSecurityId;
    data['sym_group'] = symGroup;
    data['sym_exchange'] = symExchange;
    data['sym_security_name'] = symSecurityName;
    data['sym_symbol'] = symSymbol;
    data['sym_sector_name'] = symSectorName;
    data['sym_id'] = symId;
    data['allocated_amount'] = allocatedAmount;
    data['stockCurrentPrice'] = stockCurrentPrice;
    return data;
  }
}
